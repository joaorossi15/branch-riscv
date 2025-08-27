   .data
    # global and static variables initialized

    .text
    .globl _start 
_start:
    
    # initialize vars
    addi t0, x0, 2 # a
    addi t1, x0, 4 # b
    addi t2, x0, 5 # c

    # code
    blt t0, t1, a_l_b # a < b?
    
a_g_b:
    blt t0, t2, m_a # a < c?
    
    blt t1, t2, m_c # b < c?
    jal x0, m_b

a_l_b:
    blt t1, t2, m_b # b < c?
    
    blt t0, t2, m_c # a < c?

m_a:
    addi a0, t0, 0
    jal x0, done
m_b:
    addi a0, t1, 0
    jal x0, done
m_c:
    addi a0, t2, 0
    jal x0, done
    
done:
    jal x0, done
