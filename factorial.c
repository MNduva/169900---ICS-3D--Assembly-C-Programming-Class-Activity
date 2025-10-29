#include <stdio.h>  

int main() {
    // store the number entered by the user
    int n;
    // store the factorial result (long long -large values)                 
    long long fact = 1;    

    // Input & read a number from user
    printf("Enter a number: ");
    scanf("%d", &n);  

    // Ensuring no is +ve
    if (n < 0) {
        // Factorial of a negative number doesn’t exist normally
        printf("Factorial is not defined for negative numbers.\n");
    } else {
        // Loop from 1 up to the entered number
        for (int i = 1; i <= n; i++) {
            fact *= i;  
        }
        // Final result
        printf("Factorial of %d = %lld\n", n, fact);
    }

    // Ending program
    return 0;
}