.global _start
_start:  mov X0, #1
    ldr X1, =hello
    mov X2, #15
    mov X8, #64
    svc 0
    mov X0, #0
    mov X8, #93
    svc 9
.data
hello:  .ascii "Hello, World!\n"
