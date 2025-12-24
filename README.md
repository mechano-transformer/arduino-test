# Arduino AVR開発環境

Ubuntu環境でAVRマイコン（Arduino）の開発・書き込みを行うプロジェクトです。

## ビルドとArduinoへの書き込み（例：led_for.c）

```bash
avr-gcc -g -mmcu=atmega328p ./led_for.c -o led_for.elf
avr-objcopy -I elf32-avr -O ihex ./led_for.elf ./led_for.hex
sudo avrdude -v -patmega328p -carduino -P /dev/ttyACM0 -b115200 -D -Uflash:w:led_for.hex:i

# アセンブリを出力
avr-objdump -S ./led_for.elf > led_for.s
```

## ビルドとArduinoへの書き込み（例：led_delay.c）

```bash
# ビルド時最適オプションつけること
avr-gcc -Os -Wall -g -mmcu=atmega328p ./led_delay.c -o led_delay.elf
avr-objcopy -I elf32-avr -O ihex ./led_delay.elf ./led_delay.hex
sudo avrdude -v -patmega328p -carduino -P /dev/ttyACM0 -b115200 -D -Uflash:w:led_delay.hex:i
```

## 環境構築

```bash
sudo apt update
sudo apt upgrade -y
sudo apt install -y gcc-avr binutils-avr avr-libc avrdude picocom
```

## プログラムの説明

### led_for.c
PB1ピン（Arduino Uno の Pin 9）のLED点灯/消灯を繰り返すシンプルなプログラム。

### uart_counter.c
UART（シリアル通信）でカウンター情報をコンソールに出力し、同時にLEDをトグルするプログラム。

特徴：
- UART 9600 baud で通信
- 500ms間隔でカウンター（0～9999）を出力
- LED点灯/消灯を繰り返す

## uart_counter.c のビルド

```bash
avr-gcc -g -mmcu=atmega328p ./uart_counter.c -o uart_counter.elf
avr-objcopy -I elf32-avr -O ihex ./uart_counter.elf ./uart_counter.hex
sudo avrdude -v -patmega328p -carduino -P /dev/ttyACM1 -b115200 -D -Uflash:w:uart_counter.hex:i
```

## 動作確認

### led_for.c の場合

Arduino の Pin 9（PB1）にLEDを接続します。

```
Pin 9 ---[330Ω]---[LED]---GND
```

LEDが約500msの間隔で点灯/消灯を繰り返せば成功。

### uart_counter.c の場合

Arduino をUSBで接続してから、シリアルモニタで確認：

```bash
picocom -b 9600 /dev/ttyACM1
```

以下のような出力が表示されます：
```text
========== UART Counter Example ==========
Counting started...
[TEST] Count: 0
[TEST] Count: 1
[TEST] Count: 2
...
```

`リセットボタン`を押したら再度カウントスタート

**終了：** `Ctrl+A` → `Ctrl+X`

## トラブルシューティング

| 症状 | 対処法 |
|------|--------|
| `avr/io.h: No such file or directory` | `avr-libc` がインストールされているか確認 |
| `avrdude: ser_open(): can't open device "/dev/ttyACM0"` | ポート確認：`ls /dev/ttyACM*` |
| Arduino が認識されない | USB ケーブル確認 ／ Arduino IDE で確認 |
