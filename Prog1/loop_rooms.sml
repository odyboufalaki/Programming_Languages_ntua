fun parse file =
    let
  	    (* Open input file. *)
        fun readInt input =
  	     Option.valOf (TextIO.scanStream (Int.scan StringCvt.DEC) input)
      	val inStream = TextIO.openIn file
        val N = readInt inStream
        val M = readInt inStream


        (* Reads lines until EOF and puts them in a list as char lists *)
        fun readLines acc =
          let
            val newLineOption = TextIO.inputLine inStream
          in
            if newLineOption = NONE
            then (rev acc)
            else ( readLines ( explode (valOf newLineOption ) :: acc ))
        end;

        val plane = readLines []

    in
   	    (N,M,plane)
end;

fun first (x,_,_) = x
fun second (_,x,_) = x
fun third (_,_,x) = x
(*fun fourth (_,_,_,x) = x
fun fifth (_,_,_,_,x) = x *)

fun right (count,line,column,Maze,N,M) =
  if column <= M-2 andalso Array2.sub(Maze,line,column+1) = #"L" then (count+1,[line],[column+1])
  else (count,[],[])

fun left (count,line,column,Maze,N,M) =
  if column >= 1 andalso Array2.sub(Maze,line,column-1) = #"R" then (count+1,[line],[column-1])
  else (count,[],[])

fun up (count,line,column,Maze,N,M) =
  if line >= 1 andalso Array2.sub(Maze,line-1,column)= #"D" then (count+1,[line-1],[column])
  else (count,[],[])

fun down (count,line,column,Maze,N,M) =
  if line <= N-2 andalso Array2.sub(Maze,line+1,column)= #"U" then (count+1,[line+1],[column])
  else (count,[],[])

(*epistrefei i help 3pleta me counter kai nea xlist kai ylist*)
fun help (xlist,ylist,count,line,column,Maze,N,M) =
  let
    val a = right (count,line,column,Maze,N,M)
    (*val temp_count = #1 a*)
    val b = left (#1 a,line,column,Maze,N,M)
    (*val temp_count = #1 b*)
    val c = up (#1 b,line,column,Maze,N,M)
    (*val temp_count = #1 c*)
    val d = down (#1 c,line,column,Maze,N,M)
  in
    (#1 d, (#2 a)@(#2 b)@(#2 c)@(#2 d) @ xlist,(#3 a)@(#3 b)@(#3 c)@(#3 d) @ ylist )
  end;

fun first_last_col (i,Maze,xlist,ylist,count,N,M) =
  if i = N then (count,xlist,ylist)
  else
    let
      val l = Array2.sub(Maze,i,0)
      val r = Array2.sub(Maze,i,M-1)
    in
      if l = #"L" andalso r = #"R" then  first_last_col (i+1,Maze,i::i::xlist,0::M-1::ylist,count+2,N,M)
      else
        if l = #"L" then first_last_col (i+1,Maze,i::xlist,0::ylist,count+1,N,M)
        else
          if  r = #"R" then first_last_col (i+1,Maze,i::xlist,M-1::ylist,count+1,N,M)
          else
            first_last_col (i+1,Maze,xlist,ylist,count,N,M)
    end;

fun first_last_row (i,Maze,xlist,ylist,count,N,M) =
  if i = M then (count,xlist,ylist)
  else
    let
      val u = Array2.sub(Maze,0,i)
      val d = Array2.sub(Maze,N-1,i)
    in
      if u = #"U" andalso d = #"D" then  first_last_row (i+1,Maze,0::N-1::xlist,i::i::ylist,count+2,N,M)
      else
        if u = #"U" then first_last_row (i+1,Maze,0::xlist,i::ylist,count+1,N,M)
        else
          if  d = #"D" then first_last_row (i+1,Maze,N-1::xlist,i::ylist,count+1,N,M)
          else
            first_last_row (i+1,Maze,xlist,ylist,count,N,M)
    end;

fun proc (xlist,ylist,count,Maze,N,M) =
  if xlist = [] andalso ylist = [] then count
  (*else if hd xlist = ~1 andalso hd ylist = ~1 then proc (tl xlist, tl ylist,count,Maze,N,M) *)
  else
    let
      (*val line = hd xlist
      val column = hd ylist*)
      (*val xlist = tl xlist
      val ylist = tl ylist *)
      val h = help(tl xlist,tl ylist,count,hd xlist,hd ylist,Maze,N,M)
    in
      proc (#2 h,#3 h,#1 h,Maze,N,M)
    end;


fun loop_rooms inputFile =
  let
    val inputTuple = parse inputFile
    val N = first inputTuple
    val M = second inputTuple
    val lista = tl (third(inputTuple))
    val Maze = Array2.fromList lista
    (*val xlist = []
    val ylist = []*)
    val TripleTuple = first_last_row(0,Maze,[],[],0,N,M)
    (*val xlist = second TripleTuple
    val ylist = third TripleTuple
    val count = first TripleTuple*)
    val TTuple = first_last_col(0,Maze,second TripleTuple,third TripleTuple,first TripleTuple,N,M)
    (*val xlist = second TripleTuple
    val ylist = third TripleTuple
    val count = first TripleTuple *)
    val value = proc(second TTuple,third TTuple,first TTuple,Maze,N,M)
    val result = N*M-value
  in
  print(Int.toString(result)^"\n")
end;
