;
; file: kostur.asm
; Kostur asemblerskog programa
;
%include "asm_io.inc"
segment .data
outmsg1 db "Helou helou", 0
input1 resd 1
;
; ovde idu podaci koji se inicijalizuju
;

segment .bss
;
; neinicijalizovani podaci se stavljaju u .bss segment
;

segment .text
	global _asm_main
_asm_main:
	enter 0,0 ; ulazna rutina
	pusha
;
; U ovom delu ide kod koji nesto radi. Ne modifikovati kod

; unutar .text segmenta pre ili posle ovog komentara
;
    mov eax, outmsg1
    call print_string
	call print_nl

	my_loop:
		call read_int
		shl eax, 1
		mov [input1], eax
		call print_int
		call print_nl
		mov eax, [input1]
		jz kraj
		jmp my_loop

	kraj:



	popa
	mov eax, 0 ; vrati se u C program
	leave
	ret
    
	