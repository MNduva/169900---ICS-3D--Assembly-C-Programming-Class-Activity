#include <stdio.h>

long long factorial(int n);  // Declaration of the assembly function

int main() {
    int num;
    printf("Enter a number: ");
    scanf("%d", &num);

    long long result = factorial(num);
    printf("Factorial of %d = %lld\n", num, result);

    return 0;
}