/*
* LAB 1
*
* Creado: 4/02/2026
* Autor : Heber Poz
* Descripción: Se hicieron 2 contadores binario en conjunto a un sumador
*/
/****************************************/
// Encabezado (Definición de Registros, Variables y Constantes)
.include "M328PDEF.inc"     // Include definitions specific to ATMega328P
.dseg
.org    SRAM_START
//variable_name:     .byte   1   // Memory alocation for variable_name:     .byte   (byte size)
.cseg
.org 0x0000
 /****************************************/

// Configuración de la pila
LDI     R16, LOW(RAMEND)
OUT     SPL, R16
LDI     R16, HIGH(RAMEND)
OUT     SPH, R16
/****************************************/
// Configuracion MCU
SETUP:
//DESACTIVAR PIND0 Y PIND1
	LDI R16, 0x00
	STS UCSR0B, R16
	
	// OUTPUTS:
	LDI R16, 0x0F
	OUT DDRD, R16
	OUT DDRB, R16

	LDI R17, 0x1F
	OUT DDRC, R17

	// INPUTS, ACTIVAMOS PULL-UP
	CBI DDRD, 4
	SBI PORTD, 4

	CBI DDRD, 5
	SBI PORTD, 5

	CBI DDRB, 4
	SBI PORTB, 4

	CBI DDRB, 5
	SBI PORTB, 5

	CBI DDRC, 5
	SBI PORTC, 5

	LDI R18, 0x00
	LDI R19, 0x00
	
	LDI R17, 0x00

/****************************************/
// Loop Infinito
MAIN_LOOP:
//SUMAMOS EN EL CONTADOR SI PIND 4 ES DIFERENTE DE 1
   SBIS PIND, 4
   CALL SUMAS

   SBIS PINB, 4
   CALL SUMAS1

//RESTAMOS EN EL CONTADOR SI PIND 5 ES DIFERENTE DE 1
   SBIS PIND, 5
   CALL RESTAS

   SBIS PINB, 5
   CALL RESTAS1

// SUMATORIA DE LOS LEDS EN EL CONTADOR SI PIND 5 ES DIFERENTE DE 1

	SBIS PINC, 5
	CALL SUMATORIA

   //REGRESAMOS AL LOOP

   RJMP MAIN_LOOP
/****************************************/

// NON-Interrupt subroutines
	SUMAS:
	
	INC R18			//INCREMENTO
	ANDI R18, 0x0F	// MÁSCARA
	MOV R16, R18	// COPIAMOS EL REGISTRO
	ORI R16, 0x30	// "OR" QUE AGREGA 0x30 a R16
	OUT PORTD, R16	// SALIDA EN PORT
	CALL DELAY		//LLAMAR AL DELLAY

	RET

	SUMAS1:
	
	INC R19
	ANDI R19, 0x0F
	MOV R16, R19
	ORI R16, 0x30
	OUT PORTB, R16
	CALL DELAY

	RET

	RESTAS:

	DEC R18
	ANDI R18, 0x0F
	MOV R16, R18
	ORI R16, 0x30
	OUT PORTD, R16
	CALL DELAY

	RET

	RESTAS1:
	DEC R19		// DECREMENTO
	ANDI R19, 0x0F
	MOV R16, R19
	ORI R16, 0x30
	OUT PORTB, R16
	CALL DELAY

	RET

	SUMATORIA:

	MOV R17, R18
	ADD R17, R19
	ANDI R17, 0x1F
	MOV R16, R17
	ORI R16, 0x20
	OUT PORTC, R16

	RET

/****************************************/
// Interrupt routines 
	DELAY:
	// RUTINA DEL DELAY
	LDI R20, 0x20
	LDI R21, 0xFF
	LDI R22, 0xFF

	LOOP2:
	DEC R22
	BRNE LOOP2
	DEC R21
	BRNE LOOP2
	DEC R20
	BRNE LOOP2

	RET
