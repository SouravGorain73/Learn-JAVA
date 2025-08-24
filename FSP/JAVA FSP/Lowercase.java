import java.util.Scanner;

public class Lowercase{
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        System.out.print("Enter a string to make it Uppercase and Lowercase : ");
        String Str = input.nextLine();

        System.out.println("Lowercase Value : ");
        System.out.println(Str.toLowerCase());
        System.out.println("Uppercase Value : ");
        System.out.println(Str.toUpperCase());
    }
}