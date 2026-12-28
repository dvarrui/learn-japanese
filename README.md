
[![Gem Version](https://badge.fury.io/rb/learn-japanese.svg)](https://badge.fury.io/rb/learn-japanese)

# Learn Japanese

`learn-japanese` helps to learn japanese: Hiragana.

> The gem will grow... at the same time I'm learning too... I hope.

## Installation

1. Install Ruby on your system.
2. Open a terminal and run `gem install learn-japanese`, to install the Ruby gem.

## Usage

* Open a terminal and run `learn-japanese` command to show available functions.

```
$ ./learn-japanese                   

Commands:
  learn-japanese choose          # Choose the right answer
  learn-japanese help [COMMAND]  # Describe available commands or one specific command
  learn-japanese hiragana        # Show the hiragana syllabary
  learn-japanese meaning         # Choose the right meaning
  learn-japanese romaji          # Write Romaji for every word
  learn-japanese short           # Write right answer
  learn-japanese sound           # Util: Write sounds and show Hiragana
  learn-japanese tree            # Print a tree of all available commands
  learn-japanese version         # Show the program version
```

# Games

## Choose

```
$ ./learn-japanese choose

Choose the right position:
[ 0/10 ] え, しゅ, う, ん e? (1,2,3,4) 1
[ 1/10 ] せ, げ, け, ぜ ke? (1,2,3,4) 3
[ 2/10 ] ち, さ, ら, ざ ra? (1,2,3,4) 4
The answer is ら
[ 2/10 ] じょ, しゅ, じゃ, じゅ ju? (1,2,3,4) 
```

## Short

```
$ learn-japanese short 

Write Romaji symbol:
[ 0/10 ] う ? u
[ 1/10 ] ぺ ? pe
[ 2/10 ] ぢ ? da
The answer is dji
[ 2/10 ] みゃ ? 
```

## Romaji

```
$ learn-japanese romaji

Write Romaji word:
[ 1/10 ] じゅうご: juugo
         quince
[ 2/10 ] じゅうきゅう: juukyuu
         diecinueve
[ 3/10 ] すいか: sui
         sandía (suika)
[ 3/10 ] かさ: 
```

```
$ learn-japanese romaji -l spanish

Write Romaji word:
[ 1/10 ] nombre: namae
         なまえ
[ 2/10 ] catorce: juuyon
         じゅうよん
[ 3/10 ] voz: koa
         こえ (koe)
[ 3/10 ] siete: 
```

## Meaning

```
$ learn-japanese meaning

Choose the right meaning:
         1. setenta
         2. cuarenta
         3. botella de plástico
         4. intentar leer
[ 1/10 ] よんじゅう: 2
         よんじゅう yonjuu (cuarenta)
Choose the right meaning:
         1. veintidos
         2. ochocientos
         3. voz
         4. plátano
[ 2/10 ] こえ: 
```

```
$ learn-japanese meaning -l spanish

Choose the right meaning:
         1. さんじゅういち
         2. はっぴゃく
         3. きく
         4. いちまん
[ 1/10 ] ochocientos: 2
         ochocientos happyaku (はっぴゃく)
Choose the right meaning:
         1. じゅうなな
         2. みんな
         3. いか
         4. ごじゅう
[ 2/10 ] cincuenta: 
```

## Sounds

```
$ ./learn-japanese sound 

Example: a i => あい （amor - ái）

Write sounds ? da bi to
Hiragana    => だびと
Spanish     => ?
Pronounce   => dabito

Write sounds ? konnichiwa
Hiragana    => こんにちは
Spanish     => hola
Pronounce   => konnichiwa

Write sounds ? 
```

# ANEXO

## Hiragana

> Enlaces de interés:
> * [Hiragana](https://unicode-table.com/en/blocks/hiragana/)
> * https://unicode-table.com/en/blocks/hiragana/
> * https://www.nhk.or.jp/lesson/es/letters/hiragana.html
