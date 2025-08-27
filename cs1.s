   .data
    # global and static variables initialized

    .text
    .globl _start 
_start:
    
    # initialize vars
    addi t0, x0, 0 # i
    addi t1, x0, 0 # j
    addi t2, x0, 2 # g
    addi t3, x0, 1 # h

    # code
    bne t0, t1, else
    add t4, t2, t3
    jal x0, exit

else:
    sub t4, t2, t3
    
exit:
    jal x0, exit
