#include <stdio.h>
#include <stdlib.h>

/* reads a number and checks that it is between 0 and max */
int read_number(char *text, double max, double *number)
{
    char *end;
    *number = strtod(text, &end);
    if (end == text || *end != '\0') return 0;
    if (!(*number >= 0 && *number <= max)) return 0;
    return 1;
}

int main(int argc, char *argv[])
{
    double money, years, rate, inflation;
    double prices = 1.0;
    int i;

    if (argc != 5) {
        printf("Usage: interest money years rate inflation\n");
        return 1;
    }

    if (!read_number(argv[1], 1000000000, &money) ||
        !read_number(argv[2], 100, &years) ||
        !read_number(argv[3], 100, &rate) ||
        !read_number(argv[4], 100, &inflation) ||
        years != (int)years) {
        printf("Error: invalid input\n");
        return 1;
    }

    for (i = 0; i < years; i++) {
        money = money * (1 + rate / 100);
        prices = prices * (1 + inflation / 100);
    }

    printf("Money after %d years: %.2f\n", (int)years, money);
    printf("Value in today's money: %.2f\n", money / prices);
    return 0;
}
