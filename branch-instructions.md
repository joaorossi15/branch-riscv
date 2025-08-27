# BRANCH INSTRUCTIONS


## CONDITIONAL JUMPS 
- beq rs1, rs2, label -> branch if equal (goto if rs1 == rs2) 
- bne rs1, rs2, label -> branch if not equal (goto if rs1 != rs2)
- blt rs1, rs2, label -> branch if less than (goto if rs1 < rs2)
- bltu rs1, rs2, label -> blt unsigned (goto if rs1 < rs2)
- bge rs1, rs2, label -> branch if greater than or equal (goto if rs1 >= rs2)
- bgeu rs1, rs2, label -> bge unsigned (goto if rs1 >= rs2)


## INDIRECT JUMPS
- jal rd, offset -> relative jump, jump to pc + offset and save return address on rd
- jalr rs1, rd, offset -> absolute/indirect jump, jump to `(rs1 + offset) & ~1` and save ra in rd
