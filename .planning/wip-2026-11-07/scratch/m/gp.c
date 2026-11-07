#include <stdio.h>
#include <unistd.h>
pid_t getpid(void){ return 42; }
int main(void){ printf("%d\n", (int)getpid()); return 0; }
