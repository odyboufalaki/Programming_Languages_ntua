
(*o algorithmos mas vasistike se afton https://www.geeksforgeeks.org/largest-subarray-having-sum-greater-than-k/ *)

fun parse file =
    let
  	    (* A function to read an integer from specified input. *)
        fun readInt input =
  	     Option.valOf (TextIO.scanStream (Int.scan StringCvt.DEC) input)

  	    (* Open input file. *)
      	val inStream = TextIO.openIn file

        (* Read N,K and consume newline. *)
  	    val Days = readInt inStream
        val Hospitals = readInt inStream
        val _ = TextIO.inputLine inStream


        (* A function to read N integers from the open file. *)
      	fun readInts 0 acc = rev acc (* Replace with 'rev acc' for proper order. *)
      	  | readInts i acc = readInts (i - 1) (readInt  inStream :: acc)

    in
   	    (Days, Hospitals , readInts Days [])
     end;

fun first (x,_) = x;
fun second (_,x) = x;


fun compare ((x,y),(w,z)) =
      if x = w then y > z
      else x > w;


fun prefixSumCreator ([],Days,sum,idx) = []
    | prefixSumCreator(h::t,Days,sum,idx) =
        (sum+h,idx)::prefixSumCreator(t,Days,sum+h,idx+1)

fun minIndCreator (minInd,preSumSortedArray,idx,Days) =
          if idx = 0 then ( Array.update(minInd,idx,second(Array.sub(preSumSortedArray,idx))); minIndCreator(minInd,preSumSortedArray,idx+1,Days) )
          else
            if idx = Days then minInd
            else
              let
                val minimum = Int.min(Array.sub(minInd,idx-1),second(Array.sub(preSumSortedArray,idx)))
              in
                (Array.update(minInd,idx,minimum); minIndCreator(minInd,preSumSortedArray,idx+1,Days))
              end

fun binarySearch (preSumSortedArray,Days,value,left,right) =
      let
        val mid = (left + right) div 2
        val result = ~1
      in
        if first(Array.sub(preSumSortedArray,mid)) = value then mid
        else
          if first(Array.sub(preSumSortedArray,mid)) < value then binarySearch(preSumSortedArray,Days,value,mid+1,right)
          else
            binarySearch(preSumSortedArray,Days,value,left,mid-1)
      end

fun traversal (Arr,idx,Days,Sum,maxlen,preSumSortedArray,minInd) =
      if idx = Days then maxlen
      else
        let
          val sum = Sum + Array.sub(Arr,idx)
        in
          if (sum >= 0) then traversal(Arr,idx+1,Days,sum,idx+1,preSumSortedArray,minInd)
          else
            let
              val index = binarySearch(preSumSortedArray,Days,sum,0,Days-1)
              val minind = Array.sub(minInd,index)
              val maxlen1 = Int.max(maxlen,idx-minind);
             in
              if (index <> ~1 andalso minind < idx) then (traversal(Arr,idx+1,Days,sum,maxlen1,preSumSortedArray,minInd))
              else traversal(Arr,idx+1,Days,sum,maxlen1,preSumSortedArray,minInd)
            end
        end



(*fun longSub (list, days, hospitals) = *)
fun longest inputFile =
let
 val input = parse inputFile
 val Days = #1 input
 val Hospitals = #2 input
 val List = #3 input
 val List = map (fn x => ~x) List
 val List = map (fn x => x-Hospitals) List
 val Arr = Array.fromList List
 val preSumList = prefixSumCreator(List,Days,0,0)
 val preSumSortedList = ListMergeSort.sort compare preSumList
 val preSumSortedArray = Array.fromList preSumSortedList
 val minInd = Array.array(Days,0)
 val minInd = minIndCreator(minInd,preSumSortedArray,0,Days)
 val result = traversal(Arr,0,Days,0,0,preSumSortedArray,minInd)
in
    print(Int.toString(result)^"\n")
end;
