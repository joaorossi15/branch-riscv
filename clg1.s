   .data
    # global and static variables initialized

    .text
    .globl _start 
_start:
    
    # initialize vars
    addi t0, x0, 0

    # code
    blt t0, x0, neg
    bne t0, x0, pos 
    
zero:
    addi t1, x0, 0
    jal x0, done
neg:
    addi t1, x0, -1
    jal x0, done
pos:
    addi t1, x0, 1
    jal x0, done
        
done:
    jal x0, done
    
