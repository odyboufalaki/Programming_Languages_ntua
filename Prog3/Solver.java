import java.util.*;
public class Solver {
  public State solve(State initial){
    Queue<State> remaining = new ArrayDeque<State>();
    Set<String> seen = new HashSet<>();
    remaining.add(initial); // to remaining exei ta nodes tou trexontos epipedou
    if(initial.isFinal()) return null; // des an einai eksarxis sorted

    while(!remaining.isEmpty()){
      State s = remaining.remove(); //vgale to prwto node
      ArrayDeque<Integer> q = s.getqueue();  // pare to queue tou node
      ArrayDeque<Integer> st = s.getstack(); // pare to stack toy node
      String str = s.getString();           // pare to string toy node
      String pair = new String(q.toString() + st.toString()); // sto seen apothikevoume strings queue concatenated me stack
      State temp = new State(q,st,str); // krata antigrafo tou s
        if(!seen.contains(pair)){       // an den einai sto seen kane Q kai S an einai valid kiniseis
          if (!s.queue.isEmpty()) {  // kai prosthese ta sto remaining
            State n = s.nextq();
            remaining.add(n);
          }

          if (!temp.stack.isEmpty()){
            State p = temp.nexts();
            if(p.isFinal()) return p;  // an einai kinisi S koita gia Final
            remaining.add(p);
          }
          seen.add(pair); // otan kaneis tis kiniseis pou ginodai prosthese to sto seen
        }
      }
    return null;
  }
}
