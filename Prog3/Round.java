import java.io.*;
import java.util.*;

public class Round {

  public static void main (String args[]){
    try {
      BufferedReader reader = new BufferedReader(new FileReader(args[0]));  // diavasma eisodou apo to arxeio
      String line = reader.readLine();
      String [] a = line.split(" ");
      int N = Integer.parseInt(a[0]); // poleis
      int K = Integer.parseInt(a[1]); // amaksia
      line = reader.readLine();
      String [] initCarsOfStrings = line.split(" ");
      int [] initCars = new int[K];
      for (int i = 0; i < K; i++)
        initCars[i] = Integer.parseInt(initCarsOfStrings[i]); // pinakas amaksiwn
      reader.close(); // edw teleiwnei i anagnwsi tou input

      Arrays.sort(initCars); // sortaroume ton pinaka me ta cars
      // vgale ta duplicates apo ton InitCars afoy ypologiseis ton pinaka syxnotitwn gia tis poleis
      int[] Cars = new int[K]; // pinakas xwris duplicates
      int[] Cities = new int[N]; // pinakas me plithos amaksiwn ana poli
      int j = 0;
      for (int i=0; i<K-1; i++) {
          Cities[initCars[i]]++;
          if (initCars[i] != initCars[i+1]) {
              Cars[j++] = initCars[i];
          }
      }
      Cities[initCars[K-1]]++;
      Cars[j++] = initCars[K-1];
      int length = j; // mikos pinaka Cars xwris ta duplicates
      // twra exoume Cars gia poleis pou exoun amaksia kai Cities gia syxnotites
      // yplogismos sum kai max gia finalstate to 0
      int sum = 0; // tha krataei to trexwn athroisma apostasewn apo poli stoxo
      int max = 0; // tha krataei tin megisti apostasi apo poli stoxo
      for (int i = 0; i < K; i++) {
        if(initCars[i]!=0){
          sum += N-initCars[i];
          max = Math.max(max,N-initCars[i]);
        }
      }
      int minsum = 0; // elaxistes kiniseis
      int mincity = 0; // elaxisti poli
      // elegxos synthikis gia pithani lysi gia poli stoxo 0
      if (max <= sum-max+1){
        minsum = sum;
        mincity = 0;
      }
      // twra tha doume gia ta alla pithana final states
      int maxindex = 0; // gia sortarismeno pinaka Cars xwris duplicates opou to Cars[maxindex] periexei ton arithmo tis amesws deksioteris polis pou exei amaksi (to max einai to amesws deksiotero amaksi se kapoia poli gyrnontas deksiostrofa tis poleis)
      if(Cars[0]==0) {
        maxindex=1;
      }
      for (int finalstate = 1; finalstate < N; finalstate++){
        sum += K-N*Cities[finalstate]; // neo athroisma apostasewn apo stoxo
        // prepei na vroume kai to neo max
        if (Cities[finalstate]==0) {
          max++; // apli periptwsi opou i nea poli stoxos den exei aftokinita
        }
        else {
          if (maxindex==length-1){ // an exeis ftasei sto telos tou pinaka Cars pigaine stin arxi
            maxindex = 0 ;
            }
          else {
            maxindex++; // alliws dwse to amesws deksiotero index opou epeidi o Cars einai Sorted tha periexei tin amesws deksioteri poli pou exei amaksi
          }
          // ftiaksame to maxindex pame na vroume to neo max
          if(Cars[maxindex]<=finalstate){ // poli stoxos pio "deksia" apo amesws prwti deksia poli me amaksi ara apli metavasi xwris na kanoume kyklo
            max = finalstate-Cars[maxindex];
          }
          else { // poli stoxos pio aristera apo amesws prwti deksia poli me amaksi ara prepei na kanoume kyklo gia na ftasoume
            max = N-Cars[maxindex]+finalstate;
          }
        }
        // pleon kseroume to neo max kai to neo sum ara menei elegxos gia valid final state kai kratame mikrotero sum kai mikrotero arithmo polis
        if (max <= sum-max+1 && ((sum < minsum) || (sum == minsum && finalstate < mincity))) {
          minsum = sum;
          mincity = finalstate;
        }
      
      }

      System.out.println(minsum+ " " + mincity);
    }

    catch(IOException e) {
      System.out.println("Something went wrong....");
    }
  }
}
