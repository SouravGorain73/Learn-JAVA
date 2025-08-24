//Q) Wap to display the use of Append Method.

//The append() method concatinates the given argument with this string

public class App{
    public static void main(String args[]){
        StringBuffer sb = new StringBuffer("Hello ");
        sb.append("Java"); //now Original string is changed
        System.out.println(sb); //Hello Java
    }
}