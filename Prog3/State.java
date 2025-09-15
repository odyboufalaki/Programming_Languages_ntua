import java.util.*;

public class State {
  public ArrayDeque<Integer> queue;
  public ArrayDeque<Integer> stack;
  public String moves;

  public State(ArrayDeque<Integer> q, ArrayDeque<Integer> s, String m) {
    queue = new ArrayDeque<Integer> (q);
    stack = new ArrayDeque<Integer> (s);
    moves = new String (m);
}

  public boolean isSorted(ArrayDeque<Integer> array) {
    boolean sorted = true;
    int temp = array.peek();
    for (int x : array) {
       if (x<temp){
         sorted = false;
         break;
       }
      temp = x;
    }
   return sorted;
}
// gia na einai teliki theloume sorted oura kai keno stack
  public boolean isFinal(){
   return stack.isEmpty() && isSorted(queue);
  }

  public State nextq(){      // kinisi Q
    int head = queue.remove();
    stack.add(head);
    return(new State(queue,stack,moves+'Q'));
  }

  public State nexts(){        // kinsi S
    int last = stack.removeLast();
    queue.add(last);
    return(new State(queue,stack,moves+'S'));
  }

  public ArrayDeque<Integer> getqueue() {
    return this.queue;
  }

  public ArrayDeque<Integer> getstack() {
    return this.stack;
  }


  public String getString() {
    return this.moves;
  }

// h equals mas koitaei isotita strings queue+stack
  @Override
  public boolean equals(Object o) {
    if (this == o) return true;
    if (o == null || getClass() != o.getClass()) return false;
    State other = (State) o;
    return (queue.toString()+stack.toString()).equals(other.queue.toString()+other.stack.toString());
    }

  @Override
  public int hashCode() {
    return Objects.hash(queue.toString(), stack.toString());
  }
}
