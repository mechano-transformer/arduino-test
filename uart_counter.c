#include <avr/io.h>
#include <stdio.h>

#define F_CPU 16000000UL
#define BAUD 9600
#define MYUBRR (F_CPU/16/BAUD - 1)

/* UART初期化 */
void uart_init(void) {
    UBRR0H = (unsigned char)(MYUBRR >> 8);
    UBRR0L = (unsigned char)MYUBRR;
    UCSR0B = (1 << RXEN0) | (1 << TXEN0);
    UCSR0C = (1 << UCSZ01) | (1 << UCSZ00);
}

/* 1文字送信 */
void uart_putchar(unsigned char c) {
    while(!(UCSR0A & (1 << UDRE0)));
    UDR0 = c;
}

/* 文字列送信 */
void uart_puts(const char *str) {
    while(*str) {
        uart_putchar(*str++);
    }
}

/* 遅延（ミリ秒） */
void delay_ms(unsigned int ms) {
    unsigned int i, j;
    for(i = 0; i < ms; i++)
        for(j = 0; j < 123; j++);
}

int main(void) {
    unsigned int count = 0;
    char buffer[32];

    /* LED出力ピン設定 */
    DDRB |= (1 << PB1);

    /* UART初期化 */
    uart_init();

    /* 起動メッセージ */
    uart_puts("\r\n========== UART Counter Example ==========\r\n");
    uart_puts("Counting started...\r\n");

    while(1) {
        /* LED トグル */
        PORTB ^= (1 << PB1);

        /* カウンター表示 */
        uart_puts("[TEST] Count: ");
        
        /* 整数を手動で文字列に変換して送信 */
        unsigned int temp = count;
        unsigned int divisor = 10000;
        unsigned char started = 0;
        
        if(temp == 0) {
            uart_putchar('0');
        } else {
            while(divisor > 0) {
                unsigned char digit = temp / divisor;
                if(digit > 0 || started) {
                    uart_putchar('0' + digit);
                    started = 1;
                }
                temp %= divisor;
                divisor /= 10;
            }
        }
        
        uart_puts("\r\n");

        count++;
        if(count > 9999) count = 0;

        delay_ms(500);
    }

    return 0;
}
