
./led_for.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
   0:	0c 94 34 00 	jmp	0x68	; 0x68 <__ctors_end>
   4:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
   8:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
   c:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  10:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  14:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  18:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  1c:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  20:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  24:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  28:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  2c:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  30:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  34:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  38:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  3c:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  40:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  44:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  48:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  4c:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  50:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  54:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  58:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  5c:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  60:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>
  64:	0c 94 3e 00 	jmp	0x7c	; 0x7c <__bad_interrupt>

00000068 <__ctors_end>:
  68:	11 24       	eor	r1, r1
  6a:	1f be       	out	0x3f, r1	; 63
  6c:	cf ef       	ldi	r28, 0xFF	; 255
  6e:	d8 e0       	ldi	r29, 0x08	; 8
  70:	de bf       	out	0x3e, r29	; 62
  72:	cd bf       	out	0x3d, r28	; 61
  74:	0e 94 40 00 	call	0x80	; 0x80 <main>
  78:	0c 94 73 00 	jmp	0xe6	; 0xe6 <_exit>

0000007c <__bad_interrupt>:
  7c:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

00000080 <main>:
#include <avr/io.h>

int main(){
  80:	cf 93       	push	r28
  82:	df 93       	push	r29
  84:	00 d0       	rcall	.+0      	; 0x86 <main+0x6>
  86:	00 d0       	rcall	.+0      	; 0x88 <main+0x8>
  88:	cd b7       	in	r28, 0x3d	; 61
  8a:	de b7       	in	r29, 0x3e	; 62
    int i,j;
    DDRB |= (1 << PB1); // ATmega328Pのピンの初期設定をする
  8c:	84 e2       	ldi	r24, 0x24	; 36
  8e:	90 e0       	ldi	r25, 0x00	; 0
  90:	fc 01       	movw	r30, r24
  92:	20 81       	ld	r18, Z
  94:	84 e2       	ldi	r24, 0x24	; 36
  96:	90 e0       	ldi	r25, 0x00	; 0
  98:	22 60       	ori	r18, 0x02	; 2xos
  9a:	fc 01       	movw	r30, r24
  9c:	20 83       	st	Z, r18

    while(1){
        PORTB ^= (1 << PB1); // ATmega328Pのピンから信号を出力
  9e:	85 e2       	ldi	r24, 0x25	; 37
  a0:	90 e0       	ldi	r25, 0x00	; 0
  a2:	fc 01       	movw	r30, r24
  a4:	30 81       	ld	r19, Z
  a6:	85 e2       	ldi	r24, 0x25	; 37
  a8:	90 e0       	ldi	r25, 0x00	; 0
  aa:	22 e0       	ldi	r18, 0x02	; 2
  ac:	23 27       	eor	r18, r19
  ae:	fc 01       	movw	r30, r24
  b0:	20 83       	st	Z, r18
        for(i=0; i<10; i++){ // for文を使ってタイミングを取る
  b2:	1a 82       	std	Y+2, r1	; 0x02
  b4:	19 82       	std	Y+1, r1	; 0x01
  b6:	12 c0       	rjmp	.+36     	; 0xdc <main+0x5c>
            for(j=0; j<1000; j++);
  b8:	1c 82       	std	Y+4, r1	; 0x04
  ba:	1b 82       	std	Y+3, r1	; 0x03
  bc:	05 c0       	rjmp	.+10     	; 0xc8 <main+0x48>
  be:	8b 81       	ldd	r24, Y+3	; 0x03
  c0:	9c 81       	ldd	r25, Y+4	; 0x04
  c2:	01 96       	adiw	r24, 0x01	; 1
  c4:	9c 83       	std	Y+4, r25	; 0x04
  c6:	8b 83       	std	Y+3, r24	; 0x03
  c8:	8b 81       	ldd	r24, Y+3	; 0x03
  ca:	9c 81       	ldd	r25, Y+4	; 0x04
  cc:	88 3e       	cpi	r24, 0xE8	; 232
  ce:	93 40       	sbci	r25, 0x03	; 3
  d0:	b4 f3       	brlt	.-20     	; 0xbe <main+0x3e>
    int i,j;
    DDRB |= (1 << PB1); // ATmega328Pのピンの初期設定をする

    while(1){
        PORTB ^= (1 << PB1); // ATmega328Pのピンから信号を出力
        for(i=0; i<10; i++){ // for文を使ってタイミングを取る
  d2:	89 81       	ldd	r24, Y+1	; 0x01
  d4:	9a 81       	ldd	r25, Y+2	; 0x02
  d6:	01 96       	adiw	r24, 0x01	; 1
  d8:	9a 83       	std	Y+2, r25	; 0x02
  da:	89 83       	std	Y+1, r24	; 0x01
  dc:	89 81       	ldd	r24, Y+1	; 0x01
  de:	9a 81       	ldd	r25, Y+2	; 0x02
  e0:	0a 97       	sbiw	r24, 0x0a	; 10
  e2:	54 f3       	brlt	.-44     	; 0xb8 <main+0x38>
int main(){
    int i,j;
    DDRB |= (1 << PB1); // ATmega328Pのピンの初期設定をする

    while(1){
        PORTB ^= (1 << PB1); // ATmega328Pのピンから信号を出力
  e4:	dc cf       	rjmp	.-72     	; 0x9e <main+0x1e>

000000e6 <_exit>:
  e6:	f8 94       	cli

000000e8 <__stop_program>:
  e8:	ff cf       	rjmp	.-2      	; 0xe8 <__stop_program>
