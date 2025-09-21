#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>
#include "time.h"

int main() {
    unsigned char hours, minutes, seconds;

    printf("Enter time in format HH MM SS: ");
    scanf("%hhu %hhu %hhu", &hours, &minutes, &seconds);

    // Проверка корректности ввода
    if (hours >= 24 || minutes >= 60 || seconds >= 60) {
        printf("Invalid time format\n");
        return 1;
    }

    increment_time(&hours, &minutes, &seconds);

    printf("New time: %02hhu:%02hhu:%02hhu\n", hours, minutes, seconds);

    return 0;
}
