import java.util.*;

class LinkedList{
    public static void main(String args[]){
        LinkedList a1 = new LinkedList();
        a1.add("Sourav");
        a1.add("Gorain");
        a1.add("20");
        System.out.println("Size of a1 after addition: "+a1.size);
        Iterator itr = a1.Iterator;
        while(itr.hasNext()){
            System.out.println(itr.next());
        }
        a1.remove("Gorain");
        a1.remove(2);
        Iterator itr2 = a1.Iterator;
        while(itr2.hasNext()){
            System.out.println(itr2.next);
        }
    }
}