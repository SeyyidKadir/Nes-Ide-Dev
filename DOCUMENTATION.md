# NES DEV IDE: Documentation · Belgeler

Make NES games in BASIC, for free. · BASIC ile NES oyunu yap, ücretsiz.

[🇬🇧 English](#english) · [🇹🇷 Türkçe](#türkçe) · [📖 Command reference · Komut sözlüğü](#command-reference--komut-sözlüğü)

![Sprite editor · Sprite editörü](screenshot-sprite-editor.png)

---

## English

The NES has 2 KB of RAM. Your smart toaster has more. This is not a problem; it is a personality. NES DEV IDE lets you write BASIC, compiles it to real 6502 code, and hands you a `.nes` ROM. You bring the ideas, it brings the bytes.

### 1. Getting started

Open `index.html` in a browser (or your GitHub Pages address). That is the whole installation. You will see:

- **Code editor** with autocomplete. Tap a line number to set a breakpoint.
- **Tabs**: 🗺️ Map, ▦ Sprite, ♪ Music, 📋 Menu, 🧩 GUI.
- **▶ RUN** (F5 / Ctrl+Enter) compiles and plays. **■** stops. **⭳ .nes** downloads the ROM.
- **📁** solution explorer and projects, **❓** quick help, **⇄** translates your code between Turkish and English.

Player 1 uses the arrow keys, **X** = A, **Z** = B, **Shift** = Select, **Enter** = Start. Player 2 uses **WASD**, **F**, **G**, **Q**, **E**. On phones, use the on-screen pad.

### 2. Your first game in three steps

**Step 1: say hello.**

```basic
BG 1
LOCATE 10, 14
PRINT "HELLO, NES!"
LOOP
  WAIT_FRAME
ENDLOOP
```

`LOOP … ENDLOOP` repeats forever and `WAIT_FRAME` waits for the next video frame (about 1/60 s). Almost every game looks like this.

**Step 2: a hero that moves.** A sprite is drawn from 8 rows of 8 characters: `.` is transparent, `1 2 3` are colours.

```basic
BG 1
PATTERN 64, "..1111..", ".111111.", "11311311", "11111111", "11111111", "1.1111.1", ".1....1.", "..1111.."
x = 120
y = 112
LOOP
  IF BUTTON(LEFT) THEN
    x = x - 2
  ENDIF
  IF BUTTON(RIGHT) THEN
    x = x + 2
  ENDIF
  IF BUTTON(UP) THEN
    y = y - 2
  ENDIF
  IF BUTTON(DOWN) THEN
    y = y + 2
  ENDIF
  SPRITE 0, x, y, 64, 0
  WAIT_FRAME
ENDLOOP
```

**Step 3: coins, score and a sound.** Now it is officially a game.

```basic
BG 1
PATTERN 64, "..1111..", ".111111.", "11311311", "11111111", "11111111", "1.1111.1", ".1....1.", "..1111.."
PATTERN 65, "...11...", "..1221..", ".122221.", ".122221.", ".122221.", ".122221.", "..1221..", "...11..."
WORD score
x = 120
y = 112
cx = 60
cy = 60
LOCATE 2, 1
PRINT "SCORE"
LOCATE 8, 1
PRINT score
LOOP
  IF BUTTON(LEFT) THEN
    x = x - 2
  ENDIF
  IF BUTTON(RIGHT) THEN
    x = x + 2
  ENDIF
  IF BUTTON(UP) THEN
    y = y - 2
  ENDIF
  IF BUTTON(DOWN) THEN
    y = y + 2
  ENDIF
  IF DIFF(x, cx) < 8 AND DIFF(y, cy) < 8 THEN
    score = score + 10
    SFX 1, "C6", 8
    cx = RND % 200 + 24
    cy = RND % 160 + 40
    LOCATE 8, 1
    PRINT score
  ENDIF
  SPRITE 0, x, y, 64, 0
  SPRITE 1, cx, cy, 65, 1
  WAIT_FRAME
ENDLOOP
```

### 3. The language

**Basics.** One statement per line, comments start with `'`. Keywords can be English or Turkish. Names ignore case and Turkish accents, so `Coin`, `coin` and `çoin` are the same variable. A variable must get a value before you read it.

**Numbers.** 8-bit (0–255) by default, `WORD` for 16-bit (0–65535). No negatives and no decimals: `0 - 1` is `255` and `7 / 2` is `3`.

**Math runs left to right.** This is the single most important rule in this document:

```basic
a = 2 + 3 * 4      ' 20, not 14
b = 2 + (3 * 4)    ' 14
LOCATE 2, 2
PRINT a
LOCATE 2, 4
PRINT b
```

Operators: `+ - * / %`, bit operators `& | ^ << >>`, comparisons `= <> < > <= >=`, and `AND OR NOT`. Parentheses always go first.

**Loops and arrays.**

```basic
ARRAY points(5)
FOR i = 0 TO 4
  points(i) = i * 10
NEXT
total = 0
i = 0
WHILE i < 5
  total = total + points(i)
  i = i + 1
WEND
REPEAT
  total = total - 1
UNTIL total < 95
PRINT total
```

`FOR … STEP`, `EXIT` and `CONTINUE` work as you expect. Two-dimensional arrays are written `ARRAY map(8, 8)`, 16-bit ones `WORD ARRAY big(10)`. Every access is bounds-checked: go outside and the screen turns **red** and shows the line number. It is rude, but useful.

**Text.** String names end in `$` and hold up to 30 characters.

```basic
name$ = "PLAYER" + " ONE"
PRINT name$
LOCATE 2, 4
PRINT LEFT(name$, 6)
LOCATE 2, 6
PRINT LEN(name$)
```

Also: `RIGHT`, `MID` (starts at 1), `SPLIT`, `SPLIT_COUNT`, `ASC`, `CHR`, `STR`, `VAL`.

**Subroutines and functions.**

```basic
FUNCTION square(n)
  RETURN n * n
END_FUNCTION

SUB add_one(BYREF v)
  v = v + 1
END_SUB

a = square(9)
CALL add_one(a)
PRINT a
```

Use `WORD FUNCTION` for 16-bit results. Recursion works, but the NES stack is small, so be gentle.

**Objects.** Yes, on an NES. Please act surprised.

```basic
CLASS Pet
  age
  SUB CONSTRUCTOR(n)
    ME.age = n
  END_SUB
  FUNCTION Speak()
    RETURN ME.age + 1
  END_FUNCTION
END_CLASS

NEW cat AS Pet(3)
PRINT cat.Speak()
```

`STRUCT` (data only) and `EXTENDS` (inheritance) are available too. See `nesneler.bas` in the examples.

### 4. Graphics

The screen is 32 × 30 tiles (256 × 240 pixels). There are two layers: the **background** (tiles) and **sprites** (things that move).

- Colours are NES colour numbers 0–63. `BG` sets the backdrop. `PALETTE 0–3` are background palettes, `PALETTE 4–7` sprite palettes.
- `SPRITE n, x, y, tile, attr`: `n` is 0–63. In `attr`, 0–3 picks the sprite palette, add 64 to flip horizontally, 128 to flip vertically.
- The NES shows at most **8 sprites per line**. More than that and they flicker or vanish. That is history, not a bug.
- `PATTERN` defines sprite tiles, `BGPATTERN` background tiles (use numbers 140–255). `TILE`, `FILL` and `ATTR_AREA` place and colour them.
- The **Sprite** tab draws tiles, the **Map** tab designs levels. `MAPPER_LOAD name` puts a level on screen.

### 5. Sound and music

`SFX channel, note, frames` plays a sound effect on channel 1–4. `PLAY "C4 E4 G4 C5", 8` plays a short melody (the game waits while it plays). `PLAY_MUSIC` loops the song you wrote in the **Music** tab in the background, `STOP_MUSIC` silences it.

### 6. Menus, GUI and the wizard

- **Menu** tab: design title screens and option lists, press **⚙ menu.bas**, then add `INCLUDE "menu.bas"` and `CALL yourMenuName()`. Variables shown in a menu must be set **before** the `INCLUDE`.
- **GUI** tab: windows, buttons, labels, text boxes, combo boxes, sliders, checkboxes and progress bars.
- Labels can be live: `LABEL 2, 4, name$, 10` or `LABEL 2, 6, score`. Call it again whenever the value changes; the width (1–30) wipes leftover letters.
- **✨ Wizard**: start a new project from a ready template.

### 7. Debugging

1. Tap a **line number** in the editor. A red mark appears. Tap again to remove it.
2. Press **▶ RUN**. The program stops *before* that line.
3. The debugger shows the line, all variables (strings and the first 16 array items too), and highlights what changed since the previous stop.

| Button | Action |
|---|---|
| ▶ / ❚❚ | Continue / pause |
| ⤓ / ⤼ | Step one line / step over |
| ⤵ / ⏭ | Step one instruction / one frame |
| 💾 / 📂 | Save / load the emulator state |

For a conditional breakpoint type `#12 if x > 5` and press **● +**. The 👁 box watches an expression, the memory view shows raw bytes, and ✎ pokes values (`x=5` or `$0300=FF`). **F9** opens or closes the debugger. Breakpoints work in the main file only.

### 8. Projects, export and cartridges

- Projects live in your **browser storage**. Clearing browser data deletes them, so export backups: 📁 → Projects → ⭱ (`.nesproj`), and ⭳ to import.
- **⭳ .nes** gives you a standard iNES ROM for any emulator or flash cart.
- A plain program gets 16 KB of code (NROM) and grows to 32 KB automatically. For bigger games use `CART` (MMC1, MMC3, UxROM, CNROM, AxROM and friends).
- `INCLUDE "other.bas"` splits large games into files. `ASM … ENDASM` lets you write 6502 yourself, for the brave.

### 9. Limits and gotchas

| Topic | Limit |
|---|---|
| Math | Left to right, unless parentheses |
| Numbers | 8-bit; `WORD` = 16-bit |
| Variables | about 323 in console RAM, about 8400 with cartridge RAM |
| Strings | 30 characters; 15 for function parameters and results (also for some strings if you use more than 8) |
| Arrays | 160 bytes in console RAM; bigger ones use cartridge RAM |
| Sprites | 64 total, 8 per line |
| Reserved words | Command names (for example `TILE` or `FRAME`) cannot be variable names |

### 10. FAQ

**Did an AI write this?** AI helped, a human steered, tested and complained until it worked. The 6502 has not filed any objections.

**Is it really free?** Yes. No premium tier, no coins, no ads.

**Will my game run on a real NES?** The ROMs are standard iNES files and are tested in the built-in emulator. If you try real hardware, tell us how it went.

**Why is `2 + 3 * 4` equal to 20?** Because the compiler reads like you read a sentence: left to right. Parentheses are free too.

**My screen turned red.** An array index went out of range. The line number on screen is the culprit.

---

## Türkçe

NES’in belleği 2 KB. Akıllı tost makinende daha fazlası var. Bu bir sorun değil, bir karakter. NES DEV IDE ile BASIC yazarsın, o da bunu gerçek 6502 koduna derleyip eline bir `.nes` ROM’u verir. Fikir senden, bayt ondan.

### 1. Başlarken

`index.html` dosyasını tarayıcıda (ya da GitHub Pages adresinde) aç. Kurulum bu kadar. Karşında şunlar var:

- **Kod editörü** (otomatik tamamlamalı). Satır numarasına dokunursan kesme noktası konur.
- **Sekmeler**: 🗺️ Harita, ▦ Sprite, ♪ Müzik, 📋 Menü, 🧩 GUI.
- **▶ RUN** (F5 / Ctrl+Enter) derler ve oynatır. **■ DUR** durdurur. **⭳ .nes** ROM’u indirir.
- **📁** çözüm gezgini ve projeler, **❓** hızlı yardım, **⇄** kodunu Türkçe ile İngilizce arasında çevirir.

1. oyuncu: ok tuşları, **X** = A, **Z** = B, **Shift** = Select, **Enter** = Start. 2. oyuncu: **WASD**, **F**, **G**, **Q**, **E**. Telefonda ekrandaki tuşları kullan.

### 2. Üç adımda ilk oyunun

**1. adım: selam ver.**

```basic
ARKA 1
KONUM 10, 14
YAZ "MERHABA NES!"
DÖNGÜ
  BEKLE_KARE
DÖNGÜ_SON
```

`DÖNGÜ … DÖNGÜ_SON` sonsuza kadar tekrarlar, `BEKLE_KARE` bir sonraki görüntü karesini bekler (yaklaşık 1/60 sn). Neredeyse her oyun böyle görünür.

**2. adım: yürüyen kahraman.** Sprite, 8 karakterlik 8 satırla çizilir: `.` saydam, `1 2 3` renktir.

```basic
ARKA 1
DESEN 64, "..1111..", ".111111.", "11311311", "11111111", "11111111", "1.1111.1", ".1....1.", "..1111.."
x = 120
y = 112
DÖNGÜ
  EĞER BUTON(SOL) İSE
    x = x - 2
  SON
  EĞER BUTON(SAG) İSE
    x = x + 2
  SON
  EĞER BUTON(YUKARI) İSE
    y = y - 2
  SON
  EĞER BUTON(ASAGI) İSE
    y = y + 2
  SON
  CİSİM 0, x, y, 64, 0
  BEKLE_KARE
DÖNGÜ_SON
```

**3. adım: altın, skor ve ses.** Artık resmen bir oyun.

```basic
ARKA 1
DESEN 64, "..1111..", ".111111.", "11311311", "11111111", "11111111", "1.1111.1", ".1....1.", "..1111.."
DESEN 65, "...11...", "..1221..", ".122221.", ".122221.", ".122221.", ".122221.", "..1221..", "...11..."
GENİŞ skor
x = 120
y = 112
ax = 60
ay = 60
KONUM 2, 1
YAZ "SKOR"
KONUM 8, 1
YAZ skor
DÖNGÜ
  EĞER BUTON(SOL) İSE
    x = x - 2
  SON
  EĞER BUTON(SAG) İSE
    x = x + 2
  SON
  EĞER BUTON(YUKARI) İSE
    y = y - 2
  SON
  EĞER BUTON(ASAGI) İSE
    y = y + 2
  SON
  EĞER FARK(x, ax) < 8 VE FARK(y, ay) < 8 İSE
    skor = skor + 10
    EFEKT 1, "C6", 8
    ax = RASTGELE % 200 + 24
    ay = RASTGELE % 160 + 40
    KONUM 8, 1
    YAZ skor
  SON
  CİSİM 0, x, y, 64, 0
  CİSİM 1, ax, ay, 65, 1
  BEKLE_KARE
DÖNGÜ_SON
```

### 3. Dil

**Temeller.** Her satıra bir komut, yorumlar `'` ile başlar. Komutlar Türkçe ya da İngilizce yazılabilir. İsimlerde büyük/küçük harf ve Türkçe harf farkı yoktur: `Altın`, `altin` ve `ALTIN` aynı değişkendir. Bir değişkeni okumadan önce ona değer vermelisin.

**Sayılar.** Varsayılan 8 bit (0–255), `GENİŞ` ile 16 bit (0–65535). Eksi ve ondalık yok: `0 - 1` sonucu `255`, `7 / 2` sonucu `3` olur.

**Hesap soldan sağa yapılır.** Bu belgedeki en önemli kural:

```basic
a = 2 + 3 * 4      ' 14 değil, 20
b = 2 + (3 * 4)    ' 14
KONUM 2, 2
YAZ a
KONUM 2, 4
YAZ b
```

İşleçler: `+ - * / %`, bit işleçleri `& | ^ << >>`, karşılaştırmalar `= <> < > <= >=` ve `VE VEYA DEĞİL`. Parantez her zaman önce gelir.

**Döngüler ve diziler.**

```basic
DİZİ puan(5)
İÇİN i = 0 KADAR 4
  puan(i) = i * 10
SONRAKİ
toplam = 0
i = 0
İKEN i < 5
  toplam = toplam + puan(i)
  i = i + 1
İKEN_SON
TEKRARLA
  toplam = toplam - 1
OLANA_KADAR toplam < 95
YAZ toplam
```

`İÇİN … ADIM`, `ÇIK` ve `DEVAM_ET` beklediğin gibi çalışır. İki boyutlu dizi `DİZİ harita(8, 8)`, 16 bitlik dizi `GENİŞ DİZİ buyuk(10)` diye yazılır. Her erişim sınır kontrolünden geçer: dışarı taşarsan ekran **kırmızı** olur ve satır numarası görünür. Kabadır ama işe yarar.

**Metinler.** Metin değişkeninin adı `$` ile biter, en fazla 30 karakter tutar.

```basic
ad$ = "BIRINCI" + " OYUNCU"
YAZ ad$
KONUM 2, 4
YAZ SOL(ad$, 7)
KONUM 2, 6
YAZ UZUNLUK(ad$)
```

Ayrıca: `SAĞ`, `ORTA` (1’den başlar), `BÖL`, `BÖL_SAYISI`, `KOD`, `KARAKTER`, `METİN`, `DEĞER`.

**Alt programlar ve fonksiyonlar.**

```basic
FONKSİYON karesi(n)
  DÖNDÜR n * n
FONKSİYON_SON

ALTPROGRAM bir_ekle(REFERANS v)
  v = v + 1
ALTPROGRAM_SON

a = karesi(9)
ÇAĞIR bir_ekle(a)
YAZ a
```

16 bit sonuç için `GENİŞ FONKSİYON` kullan. Özyineleme çalışır ama NES’in yığını küçüktür, nazik ol.

**Nesneler.** Evet, NES’te. Şaşırmış gibi yap lütfen.

```basic
SINIF Kedi
  yas
  ALTPROGRAM YAPICI(n)
    BEN.yas = n
  ALTPROGRAM_SON
  FONKSİYON Miyav()
    DÖNDÜR BEN.yas + 1
  FONKSİYON_SON
SINIF_SON

YENİ tekir OLARAK Kedi(3)
YAZ tekir.Miyav()
```

`YAPI` (yalnız veri) ve `MİRAS` (kalıtım) da var. Örneklerdeki `nesneler.bas` dosyasına bak.

### 4. Grafik

Ekran 32 × 30 karodur (256 × 240 piksel). İki katman vardır: **arka plan** (karolar) ve **sprite’lar** (hareket edenler).

- Renkler 0–63 arası NES renk numarasıdır. `ARKA` zemin rengini belirler. `PALET 0–3` arka plan, `PALET 4–7` sprite paletleridir.
- `CİSİM n, x, y, karo, öznitelik`: `n` 0–63. Öznitelikte 0–3 sprite paletini seçer, 64 eklersen yatay, 128 eklersen dikey çevirir.
- NES bir satırda en fazla **8 sprite** gösterir. Fazlası titrer ya da kaybolur. Bu hata değil, tarih.
- `DESEN` sprite karosu, `ARKADESEN` arka plan karosu tanımlar (140–255 numaralarını kullan). `KARO`, `DOLDUR` ve `RENK_ALAN` yerleştirip boyar.
- **Sprite** sekmesinde karo çizersin, **Harita** sekmesinde bölüm tasarlarsın. `MAPPER_YÜKLE ad` bölümü ekrana getirir.

### 5. Ses ve müzik

`EFEKT kanal, nota, süre` 1–4 numaralı kanalda ses efekti çalar. `ÇAL "C4 E4 G4 C5", 8` kısa bir melodi çalar (çalarken oyun bekler). `MÜZİK_ÇAL`, **Müzik** sekmesinde yazdığın şarkıyı arka planda döndürür, `MÜZİK_DUR` susturur.

### 6. Menü, arayüz ve sihirbaz

- **Menü** sekmesi: başlık ekranı ve seçenek listesi tasarla, **⚙ menu.bas üret**’e bas, sonra `İÇE_AKTAR "menu.bas"` ve `ÇAĞIR menuAdin()` yaz. Menüde gösterilen değişkenlere `İÇE_AKTAR` satırından **önce** değer ver.
- **GUI** sekmesi: pencere, düğme, etiket, metin kutusu, açılır liste, kaydırma çubuğu, onay kutusu ve ilerleme çubuğu.
- Etiketler canlı olabilir: `ETİKET 2, 4, ad$, 10` ya da `ETİKET 2, 6, skor`. Değer değişince yeniden çağır; genişlik (1–30) eski harfleri siler.
- **✨ Sihirbaz**: hazır bir şablondan yeni proje başlat.

### 7. Hata ayıklama

1. Editörde bir **satır numarasına** dokun. Kırmızı işaret çıkar. Tekrar dokunursan kalkar.
2. **▶ RUN**’a bas. Program o satırı çalıştırmadan **önce** durur.
3. Hata ayıklayıcı satırı, bütün değişkenleri (metinler ve dizilerin ilk 16 elemanı dahil) gösterir ve son duraktan beri değişenleri boyar.

| Düğme | Ne yapar |
|---|---|
| ▶ / ❚❚ | Devam / duraklat |
| ⤓ / ⤼ | Satır adımı / üzerinden geç |
| ⤵ / ⏭ | Komut adımı / kare adımı |
| 💾 / 📂 | Emülatör durumunu kaydet / yükle |

Koşullu kesme noktası için `#12 if x > 5` yazıp **● +**’ya bas. 👁 kutusu bir ifadeyi izler, bellek görünümü ham baytları gösterir, ✎ ile değer yazarsın (`x=5` ya da `$0300=FF`). **F9** hata ayıklayıcıyı açıp kapatır. Kesme noktası yalnızca ana dosyada çalışır.

### 8. Projeler, dışa aktarma ve kartuşlar

- Projeler **tarayıcının deposunda** durur. Tarayıcı verilerini silersen gider; yedek al: 📁 → Projeler → ⭱ (`.nesproj`), geri yüklemek için ⭳.
- **⭳ .nes** her emülatörde ve flash kartta açılabilen standart bir iNES ROM’u verir.
- Sade bir programın 16 KB kod alanı vardır (NROM), gerekirse kendiliğinden 32 KB’a çıkar. Daha büyük oyunlar için `KARTUŞ` kullan (MMC1, MMC3, UxROM, CNROM, AxROM ve arkadaşları).
- `İÇE_AKTAR "diger.bas"` büyük oyunu dosyalara böler. `ASM … ASM_SON` ile kendi 6502 kodunu yazarsın (cesurlar için).

### 9. Sınırlar ve tuzaklar

| Konu | Sınır |
|---|---|
| Hesap | Parantez yoksa soldan sağa |
| Sayılar | 8 bit; `GENİŞ` = 16 bit |
| Değişkenler | konsol belleğinde yaklaşık 323, kartuş belleğiyle yaklaşık 8400 |
| Metinler | 30 karakter; fonksiyon parametre ve sonuçlarında 15 (8’den fazla metin değişkeni varsa bazılarında da) |
| Diziler | konsol belleğinde 160 bayt; büyükleri kartuş belleğini kullanır |
| Sprite | toplam 64, satır başına 8 |
| Ayrılmış kelimeler | Komut adları (örneğin `KARO` ya da `KARE`) değişken adı olamaz |

### 10. Sık sorulanlar

**Bunu yapay zekâ mı yazdı?** Yapay zekâ yardım etti; direksiyonda insan vardı. Telefonunda denedi, hata bildirdi ve çalışana kadar “hâlâ olmadı” dedi. “Her bayt elle ve acı çekerek yazılmadıysa sayılmaz” diyorsan saygı duyarız; PPU güncelleme rutinini onaltılık sayılarla yazarken kolaylıklar dileriz. Biz bu arada oyun yapıyoruz.

**Gerçekten ücretsiz mi?** Evet. Premium paket yok, jeton yok, reklam yok, “noktalı virgülün kilidini aç” paketi hiç yok.

**Oyunum gerçek NES’te çalışır mı?** ROM’lar standart iNES dosyasıdır ve yerleşik emülatörde sınanır. Gerçek donanımda denersen sonucu bize yaz.

**Neden `2 + 3 * 4` = 20?** Çünkü derleyici senin cümle okuduğun gibi okur: soldan sağa. Parantez de bedava.

**Ekranım kırmızı oldu.** Bir dizi indeksi sınırın dışına çıktı. Suçlu, ekrandaki satır numarasıdır.

---

## Command reference · Komut sözlüğü

Every command has a Turkish and an English name; use whichever you like. · Her komutun Türkçe ve İngilizce adı vardır; hangisini istersen kullan.

### Screen & text · Ekran ve yazı

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `YAZ` | `PRINT` | print text / number | metin ya da sayı yaz |
| `KONUM` | `LOCATE` | cursor: col, row | imleç: sütun, satır |
| `TEMİZLE` | `CLS` | clear the screen | ekranı temizle (imleç başa döner) |
| `ARKA` | `BG` | backdrop colour 0-63 | zemin rengi 0-63 |
| `PALET` | `PALETTE` | palette 0-7, colours | palet 0-7, renk1[, renk2, renk3] |
| `RENKLE` | `ATTR` | background palette of a 2x2 area: x, y, palette 0-3 | 2×2 karelik bölgenin arka plan paleti: x, y, palet 0-3 |
| `RENK_ALAN` | `ATTR_AREA` | set the background palette of a rectangle: x, y, width, height, palette (0-3) | bir dikdörtgenin arka plan paletini ayarla: x, y, genişlik, yükseklik, palet (0-3) |
| `KARO` | `TILE` | set a background tile: x, y, tile | arka plana tile koy: x (0-63), y (0-29), tile |
| `KARO_AL` | `TILE_AT` | read the map tile at a pixel position | haritadaki karoyu oku (piksel konumu) |
| `DOLDUR` | `FILL` | fill a rectangle: x, y, width, height, tile | dikdörtgeni tile ile doldur: x, y, genişlik, yükseklik, tile |
| `RESİM` | `PICTURE` | draw a tile picture: x, y, width, height, [palette,] "hex tile numbers" (generated by the menu editor) | karo resmi çiz: x, y, genişlik, yükseklik, [palet,] "hex karo numaraları" (menü editörü üretir) |
| `KAYDIR` | `SCROLL` | scroll the screen: x, y | ekranı kaydır: x (0-255), y (0-239) |
| `SAYFA` | `PAGE` | visible nametable 0-3 | görünen sayfa 0-3 (x kaydırmada sayfa değiştir) |
| `PENCERE` | `WINDOW` | window frame: x, y, width, height | pencere çerçevesi: x, y, genişlik, yükseklik |
| `FPS_SINIRI` | `FPS_LIMIT` | limit the game speed (frames per second, 1-60) | oyun hızını sınırla (saniyedeki kare, 1-60) |
| `SKOR_YAZ` | `SHOW_SCORE` | print SCORE (and LIVES) at the top | ekranın üstüne SKOR (ve CAN) yaz |

### Sprites & graphics · Sprite ve grafik

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `CİSİM` | `SPRITE` | sprite n, x, y, tile[, attr] | sprite n, x, y, tile[, attr] |
| `GİZLE` | `HIDE` | hide sprite(s): slot[, count] | sprite gizle: yuva[, adet] |
| `CİSİM_X` | `SPRITE_X` | read sprite X position (0-63) | sprite X konumunu oku (0-63) |
| `CİSİM_Y` | `SPRITE_Y` | read sprite Y position (0-63) | sprite Y konumunu oku (0-63) |
| `ÇARPIŞMA` | `HIT` | sprite collision: HIT(0, 1) → 1 or 0 | iki sprite çarpıştı mı? ÇARPIŞMA(0, 1) → 1 ya da 0 |
| `DESEN` | `PATTERN` | define a sprite tile: no, 8 rows x 8 chars | sprite tile çiz: no, 8 satır × 8 karakter (. 0 1 2 3) |
| `ARKADESEN` | `BGPATTERN` | define a background tile (140-255 recommended) | arka plan tile çiz (140-255 önerilir) |
| `ANİMASYON` | `ANIMATE` | play an animation: frames are defined in the Sprite tab, it advances one step per call (n = object slot) | animasyon oynat: kareler Sprite sekmesinde tanımlanır, her çağrıda bir adım ilerler (n = nesne yuvası) |
| `GRAFİK_SETİ` | `CHR_SET` | switch the CHR (graphics) set: 0 ... number of sets defined by CART - 1 | CHR (grafik) setini değiştir: 0 ... KARTUŞ ile tanımlanan set sayısı - 1 |
| `NESNE` | `OBJECT` | place a sprite from the sprite tab: slot, x, y, "name"[, attr (64 = flip)] | sprite sekmesindeki çizimi yerleştir: yuva, x, y, "ad"[, öznitelik (64 = ayna)] |

### Sound & music · Ses ve müzik

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `SES` | `SOUND` | tone period 0-2047 | ses periyodu 0-2047 (253 = La) |
| `SES2` | `SOUND2` | pulse channel 2: note or period[, volume[, duty]] | ikinci kare dalga kanalı: nota ya da periyot[, şiddet[, görev]] |
| `ÜÇGEN` | `TRIANGLE` | triangle channel (bass): note or period | üçgen dalga kanalı (bas): nota ya da periyot |
| `GÜRÜLTÜ` | `NOISE` | noise channel: period 0-15, volume 0-15[, mode 1] | gürültü kanalı: periyot 0-15, şiddet 0-15[, mod 1] |
| `SUS` | `MUTE` | stop sound effects: MUTE [channel] — 0 or none = all, 1 = pulse 1, 2 = pulse 2, 3 = triangle, 4 = noise (music keeps playing) | ses efektlerini durdur: SUS [kanal] — 0 ya da boş = hepsi, 1 = kare 1, 2 = kare 2, 3 = üçgen, 4 = gürültü (müzik sürer) |
| `EFEKT` | `SFX` | sound effect over the music: channel 1-4, note, frames[, volume[, duty]] | ses efekti, müziğin üstüne: kanal 1-4, nota, süre (kare)[, şiddet[, görev]] |
| `ÇAL` | `PLAY` | play a melody: "C4 E4 G4 -", frames per note; a string variable and a variable length work too: PLAY m$, speed | melodi çal: "C4 E4 G4 -" (- = es), nota başına kare; metin değişkeni ve değişken süre de olur: ÇAL m$, hiz |
| `MÜZİK_ÇAL` | `PLAY_MUSIC` | play the song from the music tab (looping) | müzik sekmesindeki şarkıyı arka planda çal (döngülü) |
| `MÜZİK_DUR` | `STOP_MUSIC` | stop the music | müziği durdur |

### Input · Girdi

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `BUTON` | `BUTTON` | button: LEFT RIGHT UP DOWN A B SELECT START | tuş: SOL SAG YUKARI ASAGI A B SEC BASLA |
| `GİRDİ` | `INPUT` | number input with the D-pad (A = confirm) | yön tuşlarıyla sayı al (↑↓ ±1, ←→ ±10, A = tamam) |
| `TUŞ_BEKLE` | `WAIT_KEY` | wait for a button press; WAIT_KEY(A) waits for that button only, WAIT_KEY(A, 2) for the player 2 button | bir tuşa basılmasını bekle; TUŞ_BEKLE(A) yalnız o tuşu, TUŞ_BEKLE(A, 2) 2. oyuncunun tuşunu bekler |

### Control flow · Program akışı

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `KARE` | `FRAME` | frame counter 0-255 | kare sayacı 0-255 |
| `EĞER` | `IF` | condition | koşul |
| `İSE` | `THEN` | then | koşul doğruysa (THEN) |
| `DEĞİLSE` | `ELSE` | otherwise | aksi halde |
| `SON` | `ENDIF` | end if | koşul sonu |
| `DÖNGÜ` | `LOOP` | infinite loop | sonsuz döngü |
| `DÖNGÜ_SON` | `ENDLOOP` | loop end | döngü sonu |
| `İÇİN` | `FOR` | counter loop | sayaçlı döngü |
| `KADAR` | `TO` | FOR end | İÇİN bitişi |
| `ADIM` | `STEP` | countdown / step loop (STEP -1, STEP 2 ...) | geri sayım / adımlı döngü (ADIM -1, ADIM 2 ...) |
| `SONRAKİ` | `NEXT` | loop end | döngü sonu |
| `İKEN` | `WHILE` | repeat while the condition is true | koşul doğru olduğu sürece tekrarla |
| `İKEN_SON` | `WEND` | closes a WHILE loop | İKEN döngüsünü kapatır |
| `TEKRARLA` | `REPEAT` | repeat until the condition (at least once) | koşul olana kadar tekrarla (en az 1 kez) |
| `OLANA_KADAR` | `UNTIL` | REPEAT loop condition | TEKRARLA döngüsünün koşulu |
| `ÇIK` | `EXIT` | leave the loop | döngüden çık |
| `DEVAM_ET` | `CONTINUE` | jump to the next iteration | döngünün sonraki turuna geç |
| `BİTİR` | `END` | end program | programı bitir |
| `BEKLE` | `WAIT` | wait n frames | n kare bekle |
| `BEKLE_KARE` | `WAIT_FRAME` | wait 1 frame | 1 kare bekle |
| `DÖN` | `RETURN` | return a value | değer döndür (DÖNDÜR ile aynı; ad = değer de olur) |
| `VE` | `AND` | both conditions are true | iki koşul da doğruysa |
| `VEYA` | `OR` | either condition is true | koşullardan biri doğruysa |
| `DEĞİL` | `NOT` | invert the condition | koşulu tersine çevir |

### Variables, arrays, memory · Değişkenler, diziler, bellek

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `GENİŞ` | `WORD` | 16-bit variable (0-65535) | 16 bit değişken (0-65535) |
| `DİZİ` | `ARRAY` | declare an array (2-D beyond 256) | dizi tanımla (256+ için 2 boyutlu) |
| `DİZİ_KONTROL` | `BOUNDS_CHECK` | array index checking on/off (default on: on a violation the screen turns red, the line number is shown, the program halts) | dizi indeks denetimini aç/kapat (varsayılan açık: sınır aşılırsa ekran kırmızı olur, satır no yazılır, program durur) |
| `BELLEK` | `PEEK` | read array memory: index 0-255 | dizi belleğinden oku: indeks 0-255 |
| `BELLEK_YAZ` | `POKE` | write array memory: index 0-255, value | dizi belleğine yaz: indeks 0-255, değer |
| `REM` | `REM` | açıklama / comment | açıklama / comment |
| `DİL` | `LANG` | language | dil seçimi |

### Math · Matematik

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `RASTGELE` | `RND` | random 0-255 | rastgele sayı 0-255 |
| `KAREKÖK` | `SQR` | integer square root (0-255 → 0-15) | tamsayı karekök (0-255 → 0-15) |
| `KOK` | `SQRT` | integer square root (0-255 → 0-15) | karekök |
| `MUTLAK` | `ABS` | absolute value (signed 8-bit; -3 = 253 → 3) | mutlak değer (işaretli 8 bit; -3 = 253 → 3) |
| `İŞARET` | `SGN` | sign: 0, 1 or 255 (= -1) | işaret: 0, 1 ya da 255 (= -1) |
| `MIN` | `MIN` | a < b ? a : b | a < b ? a : b |
| `MAKS` | `MAX` | the larger one | büyük olanı al |
| `FARK` | `DIFF` | absolute difference of two numbers | iki sayının farkı (mutlak değer) |
| `ORTALAMA` | `AVG` | average of two numbers (no overflow) | iki sayının ortalaması (taşma olmaz) |
| `SINIRLA` | `CLAMP` | keep a variable within min–max | değişkeni min–max aralığında tut |
| `SİNÜS` | `SIN` | sine: angle 0-255 = full circle, result -127..127 (signed) | sinüs: açı 0-255 = tam daire, sonuç -127..127 (işaretli) |
| `KOSİNÜS` | `COS` | cosine: angle 0-255 = full circle, result -127..127 (signed) | kosinüs: açı 0-255 = tam daire, sonuç -127..127 (işaretli) |

### Text strings · Metinler

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `METİN` | `STR` | number → string (in string expressions) | sayıyı metne çevir (metin ifadesinde) |
| `DEĞER` | `VAL` | string → number | metni sayıya çevir (VAL) |
| `UZUNLUK` | `LEN` | string length | metin ya da dizi uzunluğu |
| `SOL` | `LEFT` | first n characters | metnin solundan n karakter |
| `SAĞ` | `RIGHT` | last n characters | metnin sağından n karakter |
| `ORTA` | `MID` | substring | metnin ortasından parça |
| `KARAKTER` | `CHR` | code → character | kodu harfe çevir |
| `KOD` | `ASC` | code of the first character | ilk harfin kodu |
| `ORD` | `ORD` | karakterin sayısal kodu | karakterin sayısal kodu |
| `BÖL` | `SPLIT` | n-th part of a string | metni ayraçtan böl, n. parça (1’den) |
| `BÖL_SAYISI` | `SPLIT_COUNT` | number of parts | parça sayısı |

### Subroutines, functions, objects · Alt program, fonksiyon, nesne

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `ALTPROGRAM` | `SUB` | sub: SUB name(p1, ARRAY d, BYREF r) … END_SUB | alt program: ALTPROGRAM ad(p1, DİZİ d, REFERANS r) … ALTPROGRAM_SON |
| `ALTPROGRAM_SON` | `END_SUB` | end the sub | alt programı bitir |
| `ALTPROGRAMSON` | `ENDSUB` | end the sub (same as END_SUB) | alt programı bitir (ALTPROGRAM_SON ile aynı) |
| `ÇAĞIR` | `CALL` | call a sub: CALL name(arg) | alt programı çağır: ÇAĞIR ad(arg) |
| `FONKSİYON` | `FUNCTION` | function: FUNCTION name(p1, ARRAY d, BYREF r, WORD w, s$) … RETURN value (BYVAL = copy) | fonksiyon: FONKSİYON ad(p1, DİZİ d, REFERANS r, GENİŞ w, s$) … DÖNDÜR değer (DEĞERLE = kopya) |
| `FONKSİYON_SON` | `END_FUNCTION` | end the function | fonksiyonu bitir |
| `FONKSİYONSON` | `ENDFUNCTION` | end the function (same as END_FUNCTION) | fonksiyonu bitir (FONKSİYON_SON ile aynı) |
| `DÖNDÜR` | `RETURN` | return a value | değer döndür / return |
| `GENİŞ FONKSİYON` | `WORD FUNCTION` | function returning a 16-bit value (declare WORD var first; parameters may be WORD too) | 16 bit değer döndüren fonksiyon (önce GENİŞ değişken bildir, parametreler de GENİŞ olabilir) |
| `METİN FONKSİYON` | `STRING FUNCTION` | function returning a string (parameters may be strings with $ suffix) | metin döndüren fonksiyon (parametreler ad$ ile metin olabilir) |
| `DEĞERLE` | `BYVAL` | parameter by value | parametre: kopya (varsayılan) |
| `REFERANS` | `BYREF` | parameter by reference | parametre: çağıranın değişkeni değişir |
| `SINIF` | `CLASS` | class: fields + methods; create objects with NEW name AS Class | sınıf: alanlar + yöntemler; nesne için YENİ ad OLARAK Sınıf |
| `SINIF_SON` | `END_CLASS` | end of class | sınıfı kapatır |
| `SINIFSON` | `ENDCLASS` | closes a class | sınıf sonu |
| `YAPI` | `STRUCT` | struct: fields only (data record); WORD field, field = default | yapı: yalnızca alanlar (veri kaydı); GENİŞ alan, alan = varsayılan |
| `YAPI_SON` | `END_STRUCT` | end of struct | yapıyı kapatır |
| `YAPISON` | `ENDSTRUCT` | closes a struct | yapı sonu |
| `YENİ` | `NEW` | create an object: NEW name[(count)] AS Class[(args)] | nesne oluştur: YENİ ad[(adet)] OLARAK Sınıf[(argümanlar)] |
| `MİRAS` | `EXTENDS` | CLASS Name EXTENDS Parent: inherits fields and methods | SINIF Ad MİRAS Üst: üst sınıfın alan ve yöntemlerini alır |
| `OLARAK` | `AS` | type: NEW a AS Class, parameter p AS Class, field k AS Struct | tür: YENİ a OLARAK Sınıf, parametre p OLARAK Sınıf, alan k OLARAK Yapı |
| `BEN` | `ME` | this object (inside methods only): ME.field, ME.Method() | bu nesne (yalnızca yöntem içinde): BEN.alan, BEN.Yöntem() |
| `ÜST` | `BASE` | call the parent class method (inheritance) | üst sınıfın yöntemini çağır (miras) |
| `YAPICI` | `CONSTRUCTOR` | constructor: called automatically by NEW | yapıcı: YENİ sırasında otomatik çağrılır |

### Files, maps, cartridges, assembly · Dosya, harita, kartuş, assembly

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `İÇE_AKTAR` | `INCLUDE` | insert another .bas file here (compile time; no ROM cost) | başka bir .bas dosyasını buraya ekle (derleme zamanı; ROM boyutuna etki etmez) |
| `KARTUŞ` | `CART` | cartridge (mapper) and ROM size: NROM, UxROM, CNROM, MMC1, MMC3, AxROM · PRG KB, CHR KB (e.g. MMC3, 512, 256) | kartuş (mapper) ve ROM boyutu: NROM, UxROM, CNROM, MMC1, MMC3, AxROM · PRG KB, CHR KB (örn. MMC3, 512, 256) |
| `MAPPER_YÜKLE` | `MAPPER_LOAD` | load a level from the mapper tab: MAPPER_LOAD name | mapper sekmesindeki bölümü ekrana yükle: MAPPER_YÜKLE isim |
| `KATI_TANIMLA` | `SOLID_TILES` | solid tiles (up to 8 constants) | katı karolar (en fazla 8 sabit) |
| `GEÇİT_TANIMLA` | `ONEWAY_TILES` | define one-way platform tiles (up to 8) | tek yönlü platform karolarını tanımla (en fazla 8) |
| `KATI` | `SOLID` | is the tile at that point solid? (1 / 0) | o noktadaki karo katı mı? (1 / 0) |
| `GEÇİT` | `ONEWAY` | is the tile a one-way platform? (1 / 0) | o noktadaki karo tek yönlü platform mu? (1 / 0) |
| `HAREKET_HARİTA` | `MOVE_MAP` | left/right movement that stops at solid map tiles | oklarla yatay hareket; duvara çarpınca durur (haritadaki katı karolar) |
| `YERÇEKİMİ_HARİTA` | `GRAVITY_MAP` | gravity: lands on solid tiles, bumps ceilings, lands on one-way tiles only from above (ground: 1 = standing) | yerçekimi: katı karolara basar, tavana çarpar, geçit karolarına yalnız yukarıdan basar (yerde: 1 = ayakta) |
| `ZIPLA_HARİTA` | `JUMP_MAP` | jump with A (only when standing: ground = 1) | A ile zıpla (yalnızca ayaktayken: yerde = 1) |
| `ASM` | `ASM` | satır içi 6502 assembly / inline 6502 assembly: ASM … ASM_SON · {x} = değişken / variable, @etiket / @label | satır içi 6502 assembly / inline 6502 assembly: ASM … ASM_SON · {x} = değişken / variable, @etiket / @label |
| `ASM_SON` | `ENDASM` | closes an ASM block | ASM bloğunu kapatır |

### Ready-made game helpers · Hazır oyun yardımcıları

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `OYUNCU_HAREKET` | `MOVE_PLAYER` | D-pad moves x,y (screen limits) | oklarla x,y değişkenlerini hareket ettir (ekran sınırlı) |
| `RASTGELE_KONUM` | `RANDOM_POS` | give x,y a random position | x,y değişkenlerine rastgele konum ver |
| `PUAN_TOPLA` | `COLLECT_POINT` | on hit: score+1, respawn item, sound | çarpışınca skor+1, nesneyi yeniden yerleştir + ses |
| `DÜŞMAN_GEZ` | `PATROL` | bounce x left-right (dir: 0/1) | x değişkenini sağa-sola gezdir (yon: 0/1) |
| `OYUN_BİTTİ` | `GAME_OVER` | show GAME OVER and halt | OYUN BİTTİ ekranı göster ve dur |
| `YATAY_HAREKET` | `MOVE_X` | move x with left/right | sol/sağ ile x değişkenini hareket ettir |
| `ZIPLAMA` | `DO_JUMP` | jump with A on the ground; start vy = 128 | A ile zıpla (yerdeyken); vy = 128 ile başlat |
| `YERÇEKİMİ_UYGULA` | `APPLY_GRAVITY` | apply gravity (updates y and vy) | yerçekimi uygula (y ve vy güncellenir) |
| `ATEŞ_ET` | `SHOOT` | fire with B (ba: 0 idle, 1 flying) | B ile mermi at (ba: 0 boşta, 1 uçuyor) |
| `MERMİ_GÜNCELLE` | `UPDATE_BULLET` | move the bullet up and draw it (sprite slot, speed) | mermiyi yukarı ilerlet ve çiz (sprite no, hız) |
| `MERMİ_VUR` | `BULLET_HIT` | bullet hit: score+1, target respawns | mermi hedefe değerse skor+1, hedef yeniden doğar |

### Menus & GUI · Menü ve arayüz

| Türkçe | English | What it does | Ne yapar |
|---|---|---|---|
| `MENU_YÜKLE` | `MENU_LOAD` | open a menu | menüyü aç |
| `DÜĞME` | `BUTTON_CTRL` | clickable button: x, y, "text", id | tıklanabilir düğme: x, y, "metin", kimlik |
| `DÜĞMEMİ` | `ISBUTTON` | was the button pressed (A)? → 1/0 (cleared when read) | düğmeye A ile basıldı mı? → 1/0 (okununca sıfırlanır) |
| `ETİKET` | `LABEL` | label: x, y, text or variable[, width]; call again to update | etiket: x, y, metin ya da değişken[, genişlik]; tekrar çağırınca güncellenir |
| `METİNKUTUSU` | `TEXTBOX` | text box: x, y, width, id | metin kutusu: x, y, genişlik, kimlik |
| `METİNGİRİŞİ` | `TEXTINPUT` | text input: x, y, width, id, variable | metin girişi: x, y, genişlik, kimlik, değişken |
| `METİN_AL` | `TEXT_GET` | number in the box 0-255 (←→ ±1, A/B ±10) | kutudaki sayı 0-255 (←→ ±1, A/B ±10) |
| `AÇILIRLİSTE` | `COMBOBOX` | combo box: x, y, "opt1\|opt2", id | açılır liste: x, y, "seç1\|seç2", kimlik |
| `SEÇİM` | `COMBO_SEL` | combo selected index (0-based, ←→ changes) | açılır liste seçili sıra (0 ile başlar, ←→ değiştirir) |
| `KAYDIR_ÇUBUĞU` | `SLIDER` | slider: x, y, width, min, max, id | kaydırma çubuğu: x, y, genişlik, min, maks, kimlik |
| `KAYDIR_DEĞER` | `SLIDER_VAL` | slider value (←→ ±1, A/B ±10) | kaydırma çubuğu değeri (←→ ±1, A/B ±10) |
| `ONAYKUTUSU` | `CHECKBOX` | check box: x, y, id | onay kutusu: x, y, kimlik |
| `İŞARETLİ` | `IS_CHECKED` | is checkbox checked? → 1/0 (A toggles) | onay kutusu işaretli mi? → 1/0 (A ile değişir) |
| `İLERLEME` | `PROGRESS` | progress bar: x, y, width, value, max | ilerleme çubuğu: x, y, genişlik, değer, maks |
| `ODAK` | `FOCUS` | focus a control: id (0-15) | bileşene odak ver: kimlik (0-15) |
| `BİLEŞEN_SİL` | `CLEAR_GUI` | clear all controls | tüm bileşenleri sil / clear all controls |
