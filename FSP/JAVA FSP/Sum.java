
import java.util.Scanner;


public class Sum{
    public static void main(String[] args) {
        int a, b, sum;
        Scanner input = new Scanner(System.in);
        System.out.print("Enter First Number : ");
        a=input.nextInt();
        System.out.print("Enter Second Number : ");
        b=input.nextInt();
        sum = a+b;
        try{
            Thread.sleep(10000);
            System.out.println("The Sum of the Two Numbers : "+sum);
        }
        catch(InterruptedException e){
        }
    }
}