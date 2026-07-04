#include <stdio.h>

#include "ring.h"

int main(int argc, char **argv)
{
    (void)argc;
    (void)argv;

    printf("%s\n", ring_greeting());
    return 0;
}
