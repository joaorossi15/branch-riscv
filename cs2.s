    .data
    # global and static variables initialized

    .text
    .globl _start 
_start:
    
    # initialize vars
    addi t0, x0, 0
    addi t1, x0, 0xa

    # code
loop:
    bge t0, t1, exit
    addi t0, t0, 1
    jal x0, loop

exit:
    jal x0, exit
