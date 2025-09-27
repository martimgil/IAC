	.data
	.text
	.globl main

main:
    li   $t0, 0x0F0F     
    li   $t1, 0x00FF      
    
    and  $t2, $t0, $t1    
    or   $t3, $t0, $t1    
    nor  $t4, $t0, $t1    
    xor  $t5, $t0, $t1