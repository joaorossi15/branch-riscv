    .data
    # global and static variables initialized

    .text
    .globl _start 
_start:
    
    # initialize vars
    addi t0, x0, 0
    addi t1, x0, 10
    addi t2, x0, 0
    
    # code
    bgeu t0, t1, out

in:
    addi t2, t2, 10
    jal x0, exit

out:
    addi t2, t2, 5

exit:
    jal x0, exit
