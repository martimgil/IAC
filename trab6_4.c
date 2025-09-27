#include <stdio.h> 

int read_int(const char *prompt) {
    int value;
    printf("%s", prompt);
    scanf("%d", &value);
    return value;
}

void main(void) {
    int a, b, c, d, e;
    int soma = 0;

    a = read_int("Digite o primeiro numero: ");
    b = read_int("Digite o segundo numero: ");
    c = read_int("Digite o terceiro numero: ");
    d = read_int("Digite o quarto numero: ");
    e = read_int("Digite o quinto numero: ");

    if (a > 0) {
        soma += a;
    }
    if (b > 0) {
        soma += b;
    }
    if (c > 0) {
        soma += c;
    }
    if (d > 0) {
        soma += d;
    }
    if (e > 0) {
        soma += e;
    }

    printf("A soma dos numeros positivos é: %d\n", soma);
}