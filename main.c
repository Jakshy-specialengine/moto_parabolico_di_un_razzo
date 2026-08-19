#include <stdio.h>

int main() {
    int num1 = 5;
    int num2 = 7;

    num1 = scanf("%d", &num1);
    int somma = num1 + num2;
    printf("La somma di %d e %d è %d\n", num1, num2, somma);

    return 0;
}