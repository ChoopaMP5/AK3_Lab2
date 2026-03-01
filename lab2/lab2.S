.global lab2
.syntax unified
#define A #14
#define B #5
#define C #3
lab2:
	push {lr}
	// calculate
	mov r0, A
	mov r1, B
	mov r2, C
	bl test_var
	pop {pc}
test_var:
	push { r0, r1, r2, lr }
	AND r3, r0, r1 // r3 = a & b
	LSRS r3, r3, #1 // r3 = (a&b) >>
	
	mov r4, #1 //factorial result 
	mov r5, r2 //couner
cycle:
	cmp r5, #1
	ble fact_done
	
	mul r4, r4, r5 //r4 = r4 * r2
	sub r5, r5, #1 //r5 = r5 - 1
	b cycle

fact_done:
	add r3, r3, r4 //r3 = r3 + r4
	pop { r0, r1,r2, lr }
