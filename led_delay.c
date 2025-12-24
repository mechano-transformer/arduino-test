#define F_CPU 1000000UL // クロック周波数を10MHzに設定
#include <avr/io.h>
#include <util/delay.h>

int main(){
    DDRB |= (1 << PB1); // ATmega328Pのピンの初期設定をする

    while(1){
        PORTB ^= (1 << PB1); // ATmega328Pのピンから信号を出力
        
        _delay_ms(500); // 500ミリ秒の遅延を挿入
    }
    return 0;
}