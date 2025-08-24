
import java.util.Scanner;

public class Input_Sum {
    public static void main(String args[]) {
        try (Scanner Input = new Scanner(System.in)) {
            System.out.println("Enter First Number : ");
            int a = Input.nextInt();
            System.out.print("Enter Second Number : ");
            int b = Input.nextInt();
            int sum = a+b;
            System.out.println("Sum is : " + sum);
        }
    }
}
