#include <avr/io.h>

int main(){
    int i,j;
    DDRB |= (1 << PB1); // ATmega328Pのピンの初期設定をする

    while(1){
        PORTB ^= (1 << PB1); // ATmega328Pのピンから信号を出力
        for(i=0; i<10; i++){ // for文を使ってタイミングを取る
            for(j=0; j<1000; j++);
        }
    }
    return 0;
}