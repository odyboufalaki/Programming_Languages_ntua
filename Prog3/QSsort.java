import java.io.*;
import java.util.*;

public class QSsort {

  public static void main (String args[]){
    try {
      BufferedReader reader = new BufferedReader(new FileReader(args[0]));  // diavasma eisodou apo to arxeio
      String line = reader.readLine();
      String [] a = line.split(" ");
      int N = Integer.parseInt(a[0]);    // plithos arithmwn stin lista
      line = reader.readLine();
      String [] initQueueOfStrings = line.split(" ");
      ArrayDeque<Integer> initQueue = new ArrayDeque<Integer>();
      for (int i = 0; i < N; i++)
        initQueue.add(Integer.parseInt(initQueueOfStrings[i])); // h lista pou theloume na sortaroume
      reader.close();
      Solver solver = new Solver() ;   // o solver mas
      State initial = new State(initQueue, new ArrayDeque<Integer>(),""); //arxiki katastasi
      State result = solver.solve(initial); // lyse me vasi tin initial
      if (result == null) {  // an itan sorted typwse empty
        System.out.println("empty");
      }
      else {
        String res = result.getString(); // alliws pare to string twn kinisewn kai typwse to
        System.out.println(res);
       }
    }
  catch(IOException e) {
    System.out.println("Something went wrong....");
  }


 }
}
