;CS equ P3.0
;RD equ P3.1
;WR equ P3.2
;INTR equ P3.3
ORG 0000H
LJMP SENSOR_VAL
ORG 0032H
SENSOR_VAL:
READ:
	clr P0.0		; chon adc
	clr P0.2
	setb P0.2		; tao xung
again:
	jb P0.3, again	; doi INTR = 0
	clr P0.1		; bat dau doc gia tri adc
	mov R0, P1
	setb P0.1
	
	mov A, R0
	mov B, #10
	mul AB
	acall ShiftRight6	;chia 64
	
	mov P2, R0
	;setb P3.1		; ket thuc doc gia tri
	sjmp READ
ShiftRight6:
	mov R0, A
	mov R1, B
	mov R2, #6
Loop:
	CLR C
	mov A, R1
	RRC A		;dich phai byte cao 1 bit
	mov R1, A	;luu lai B sau khi srl
	
	mov A, R0
	RRC A		;dich phai bit thap 1 bit
	mov R0, A	;luu lai A sau khi srl
	DJNZ R2, Loop
	ret

END