public class Boom{
    public static void main(String[] args) {
        System.out.println("Countdown Started...");
        for(int i =10; i>= 0; i--){
            try {
                System.out.println(i);
                Thread.sleep(1000);
            } catch (InterruptedException e) {
            }
        }
        System.out.println("...BOOM...\n ABDUL SPOTTED!!!");
    }
}