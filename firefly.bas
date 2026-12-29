' ======================================================
'  ATEŞ BÖCEĞİ  -  bir NES BASIC gece oyunu
'  OKLAR: uç | A: parla (yarasaları kaçırır) | START: duraklat
'  Işık tozu topla, ışığın sönmesin. Her 6 tozda yeni gece.
'  NOT: işlemler soldan sağa yapılır (2 + 3 * 4 = 20).
' ======================================================
ARKA 1
PALET 0, 48, 56, 9
PALET 1, 26, 10, 41
PALET 4, 40, 48, 39
PALET 5, 56, 33, 39
PALET 6, 20, 36, 22
PALET 7, 44, 48, 33

' --- Sprite desenleri: böcek 64-65, yarasa 66-67, toz 68-69, uyarı 70 ---
DESEN 64, "..222...", "...222..", "....22..", ".11.333.", "11123313", "11113333", ".11..3.3", "........"
DESEN 65, "........", "........", ".222....", ".112233.", "11123313", "11113333", ".11..3.3", "........"
DESEN 66, "1.......", "11......", "111..1..", "11111111", ".1111131", "..1..111", ".......1", "........"
DESEN 67, "........", "........", ".....1..", "..111111", ".1111131", "11111111", "11.1..11", "1......."
DESEN 68, "........", "...11...", "..1221..", ".122221.", ".122221.", "..1221..", "...11...", "........"
DESEN 69, "...3....", "...1....", "..121...", "3122213.", "..121...", "...1....", "...3....", "........"
DESEN 70, "..333...", "..333...", "..333...", "..333...", "..333...", "........", "..333...", "..333..."

' --- Arka plan: yıldız, ay, çimen, toprak, ışık çubuğu ---
ARKADESEN 160, "........", "........", "...1....", "..111...", "...1....", "........", "........", "........"
ARKADESEN 161, "........", "......1.", "........", "........", ".2......", "........", "........", "........"
ARKADESEN 162, "........", ".....222", "...22222", "..2222..", ".2222...", ".222....", "222.....", "222....."
ARKADESEN 163, "........", "22......", "..2.....", "........", "........", "........", "........", "........"
ARKADESEN 164, "222.....", "222.....", ".222....", ".2222...", "..2222..", "...22222", ".....222", "........"
ARKADESEN 165, "........", "........", "........", "........", "........", "..2.....", "22......", "........"
ARKADESEN 166, "........", "..1...3.", "..1..13.", ".11..1..", ".1.1.1.1", "11.111.1", "11111111", "11111111"
ARKADESEN 167, "22222222", "22212222", "22222222", "12222221", "22222222", "22221222", "22222222", "21222222"
ARKADESEN 168, "........", "2222222.", "2222222.", "2222222.", "2222222.", "2222222.", "2222222.", "........"
ARKADESEN 169, "........", "2221111.", "222...1.", "222...1.", "222...1.", "222...1.", "2221111.", "........"
ARKADESEN 170, "........", "1111111.", "1.....1.", "1.....1.", "1.....1.", "1.....1.", "1111111.", "........"

GENİŞ skor
GENİŞ rekor
DİZİ bx(4)
DİZİ by(4)
DİZİ yd(4)
DİZİ yk(4)
DİZİ bb(4)
DİZİ mx(3)
DİZİ my(3)
DİZİ dalga(16)
DİZİ gok(4)

skor = 0
rekor = 0
zaman = 0
baslikta = 0
px = 120
py = 120
yon = 0
enerji = 128
cizili = 0
can = 3
gece = 1
sayi = 1
toplanan = 0
dokunulmaz = 0
parla = 0
akilit = 0
bkilit = 0
renk = 1
hiz = 1

İÇİN k = 0 KADAR 7
  dalga(k) = k >> 1
  m = 15 - k
  dalga(m) = k >> 1
SONRAKİ
gok(0) = 1
gok(1) = 12
gok(2) = 4
gok(3) = 15

' ================= ALT PROGRAMLAR =================
ALTPROGRAM sahne()
  TEMİZLE
  KARO 3, 4, 160
  KARO 9, 5, 161
  KARO 15, 3, 160
  KARO 20, 6, 161
  KARO 30, 8, 160
  KARO 5, 9, 161
  KARO 24, 10, 160
  KARO 1, 12, 160
  KARO 29, 13, 161
  KARO 2, 19, 161
  KARO 17, 20, 160
  KARO 27, 20, 161
  KARO 8, 24, 160
  KARO 21, 24, 161
  KARO 26, 3, 162
  KARO 27, 3, 163
  KARO 26, 4, 164
  KARO 27, 4, 165
  DOLDUR 0, 26, 32, 1, 166
  DOLDUR 0, 27, 32, 3, 167
  RENK_ALAN 0, 26, 32, 4, 1
ALTPROGRAM_SON

' START bırakılsın, sonra yeniden basılsın
ALTPROGRAM basla_bekle()
  DÖNGÜ
    EĞER BUTON(BASLA) = 0 İSE
      ÇIK
    SON
    BEKLE_KARE
  DÖNGÜ_SON
  DÖNGÜ
    zaman = zaman + 1
    rast = RASTGELE
    EĞER baslikta = 1 İSE
      t = zaman >> 2 & 15
      uy = dalga(t) * 3 + 36
      kare_no = zaman >> 2 & 1
      kare_no = kare_no + 64
      CİSİM 0, 124, uy, kare_no, 0
    SON
    EĞER BUTON(BASLA) İSE
      ÇIK
    SON
    BEKLE_KARE
  DÖNGÜ_SON
ALTPROGRAM_SON

ALTPROGRAM giris()
  GİZLE 0, 64
  ÇAĞIR sahne()
  KONUM 10, 7
  YAZ "ATEŞ BÖCEĞİ"
  KONUM 7, 11
  YAZ "OKLAR: UÇ"
  KONUM 7, 13
  YAZ "A: PARLA"
  KONUM 7, 15
  YAZ "IŞIK TOZU TOPLA"
  KONUM 7, 17
  YAZ "YARASADAN KAÇ!"
  KONUM 8, 22
  YAZ "START İLE BAŞLA"
  ÇAL "E5 G5 B5 E6", 6
  baslikta = 1
  ÇAĞIR basla_bekle()
  baslikta = 0
ALTPROGRAM_SON

ALTPROGRAM puan_yaz()
  EĞER skor > rekor İSE
    rekor = skor
  SON
  KONUM 7, 1
  YAZ skor
  KONUM 24, 1
  YAZ rekor
ALTPROGRAM_SON

' ışık çubuğunun n. karosu (her kare_no 8 birim)
ALTPROGRAM cubuk_karo(n)
  alt = n * 8
  ust = alt + 4
  EĞER enerji > ust İSE
    t = 168
  DEĞİLSE
    EĞER enerji > alt İSE
      t = 169
    DEĞİLSE
      t = 170
    SON
  SON
  sut = n + 7
  KARO sut, 2, t
ALTPROGRAM_SON

ALTPROGRAM toz_koy(n)
  t = RASTGELE % 216
  mx(n) = t + 16
  t = RASTGELE % 150
  my(n) = t + 36
ALTPROGRAM_SON

' yarasa beklemeye alınır; yarısı oyuncunun yüksekliğinden gelir
ALTPROGRAM yarasa_hazirla(n)
  yk(n) = 0
  yd(n) = RASTGELE & 1
  t = RASTGELE % 140
  by(n) = t + 40
  t = RASTGELE
  EĞER t < 128 İSE
    by(n) = py
  SON
  EĞER yd(n) = 0 İSE
    bx(n) = 0
  DEĞİLSE
    bx(n) = 240
  SON
  t = RASTGELE % 60
  bb(n) = t + 40
ALTPROGRAM_SON

ALTPROGRAM can_kaybet()
  can = can - 1
  dokunulmaz = 100
  EFEKT 4, 8, 20
  EFEKT 1, "C3", 20
  EĞER enerji < 64 İSE
    enerji = 64
  SON
  KONUM 28, 2
  YAZ can
ALTPROGRAM_SON

ALTPROGRAM yeni_gece()
  gece = gece + 1
  EĞER sayi < 4 İSE
    sayi = sayi + 1
  SON
  t = gece - 1 & 3
  renk = gok(t)
  ARKA renk
  KONUM 12, 14
  YAZ "GECE"
  KONUM 16, 14
  YAZ gece
  ÇAL "C5 E5 G5 C6", 5
  BEKLE 30
  KONUM 12, 14
  YAZ "       "
  dokunulmaz = 60
ALTPROGRAM_SON

ALTPROGRAM yeni_oyun()
  skor = 0
  can = 3
  gece = 1
  sayi = 1
  toplanan = 0
  enerji = 128
  px = 120
  py = 120
  yon = 0
  dokunulmaz = 60
  parla = 0
  akilit = 1
  bkilit = 1
  GİZLE 0, 64
  ÇAĞIR sahne()
  renk = 1
  ARKA renk
  KONUM 2, 1
  YAZ "SKOR:"
  KONUM 18, 1
  YAZ "REKOR:"
  KONUM 2, 2
  YAZ "IŞIK"
  KONUM 24, 2
  YAZ "CAN"
  KONUM 28, 2
  YAZ can
  ÇAĞIR puan_yaz()
  İÇİN j = 0 KADAR 15
    ÇAĞIR cubuk_karo(j)
  SONRAKİ
  cizili = enerji
  İÇİN j = 0 KADAR 3
    ÇAĞIR yarasa_hazirla(j)
    bb(j) = j * 40 + 90
  SONRAKİ
  İÇİN j = 0 KADAR 2
    ÇAĞIR toz_koy(j)
  SONRAKİ
ALTPROGRAM_SON

ALTPROGRAM bitti()
  GİZLE 0, 64
  ARKA 15
  KONUM 11, 11
  YAZ "IŞIK SÖNDÜ"
  KONUM 10, 14
  YAZ "SKOR"
  KONUM 16, 14
  YAZ skor
  KONUM 10, 16
  YAZ "REKOR"
  KONUM 16, 16
  YAZ rekor
  KONUM 9, 19
  YAZ "START: TEKRAR"
  ÇAL "G4 E4 C4 - C3", 10
  ÇAĞIR basla_bekle()
ALTPROGRAM_SON

' ================= ANA DÖNGÜ =================
ÇAĞIR giris()
DÖNGÜ
  ÇAĞIR yeni_oyun()
  DÖNGÜ
    zaman = zaman + 1

    ' --- duraklat ---
    EĞER BUTON(BASLA) = 0 İSE
      bkilit = 0
    SON
    EĞER BUTON(BASLA) İSE
      EĞER bkilit = 0 İSE
        KONUM 11, 14
        YAZ "DURAKLADI"
        ÇAĞIR basla_bekle()
        KONUM 11, 14
        YAZ "         "
        bkilit = 1
      SON
    SON

    ' --- uçuş ---
    EĞER BUTON(SOL) İSE
      yon = 64
      EĞER px > 9 İSE
        px = px - 2
      SON
    SON
    EĞER BUTON(SAG) İSE
      yon = 0
      EĞER px < 238 İSE
        px = px + 2
      SON
    SON
    EĞER BUTON(YUKARI) İSE
      EĞER py > 32 İSE
        py = py - 2
      SON
    SON
    EĞER BUTON(ASAGI) İSE
      EĞER py < 196 İSE
        py = py + 2
      SON
    SON

    ' --- parlama ---
    EĞER parla > 0 İSE
      parla = parla - 1
    SON
    EĞER BUTON(A) = 0 İSE
      akilit = 0
    SON
    EĞER BUTON(A) İSE
      EĞER akilit = 0 VE parla = 0 VE enerji > 24 İSE
        akilit = 1
        parla = 60
        enerji = enerji - 24
        EFEKT 4, 3, 8
        EFEKT 2, "C6", 10
        İÇİN i = 0 KADAR 3
          EĞER yk(i) = 1 İSE
            yk(i) = 2
          SON
        SONRAKİ
        ARKA 48
        BEKLE 2
        ARKA renk
      SON
    SON

    ' --- ışık azalır ---
    t = zaman & 7
    EĞER t = 0 VE enerji > 0 İSE
      enerji = enerji - 1
    SON
    EĞER enerji = 0 İSE
      ÇAĞIR can_kaybet()
    SON
    t = zaman & 31
    EĞER t = 0 VE enerji < 32 İSE
      EFEKT 1, "A5", 4
    SON

    ' --- cırcır böcekleri ---
    t = zaman & 127
    EĞER t = 0 VEYA t = 7 İSE
      EFEKT 2, "B6", 2, 3
    SON

    ' --- ışık tozları (sprite 1-3) ---
    İÇİN i = 0 KADAR 2
      t = zaman >> 3 + (i * 5) & 15
      y = my(i) + dalga(t)
      kare_no = zaman >> 4 & 1
      kare_no = kare_no + 68
      s = i + 1
      x = mx(i)
      CİSİM s, x, y, kare_no, 3
      EĞER FARK(px, x) < 8 VE FARK(py, y) < 8 İSE
        skor = skor + 10
        enerji = enerji + 32
        EĞER enerji > 128 İSE
          enerji = 128
        SON
        EFEKT 1, "E6", 4
        EFEKT 2, "B5", 6
        ÇAĞIR toz_koy(i)
        ÇAĞIR puan_yaz()
        toplanan = toplanan + 1
        EĞER toplanan >= 6 İSE
          toplanan = 0
          ÇAĞIR yeni_gece()
        SON
      SON
    SONRAKİ

    ' --- yarasalar (sprite 4-11) ---
    İÇİN i = 0 KADAR 3
      s = i * 2 + 4
      s2 = s + 1
      EĞER i < sayi İSE
        durum = yk(i)
        x = bx(i)
        y = by(i)
        EĞER durum = 0 İSE
          bb(i) = bb(i) - 1
          GİZLE s2, 1
          EĞER bb(i) < 36 İSE
            ux = 8
            EĞER yd(i) = 1 İSE
              ux = 240
            SON
            CİSİM s, ux, y, 70, 2
          DEĞİLSE
            GİZLE s, 1
          SON
          EĞER bb(i) = 0 İSE
            yk(i) = 1
          SON
        DEĞİLSE
          hiz = 1
          EĞER gece > 4 İSE
            hiz = 2
          SON
          t = i & 1
          EĞER gece > 2 VE t = 1 İSE
            hiz = 2
          SON
          EĞER durum = 2 İSE
            y = y - 4
            EĞER y < 32 İSE
              yk(i) = 3
            SON
          DEĞİLSE
            EĞER yd(i) = 0 İSE
              x = x + hiz
              EĞER x >= 240 İSE
                yk(i) = 3
              SON
            DEĞİLSE
              EĞER x <= hiz İSE
                yk(i) = 3
              SON
              x = x - hiz
            SON
          SON
          bx(i) = x
          by(i) = y
          EĞER yk(i) = 3 İSE
            GİZLE s, 2
            ÇAĞIR yarasa_hazirla(i)
          DEĞİLSE
            t = zaman >> 1 + (i * 4) & 15
            yy = dalga(t) * 2 + y
            kare_no = zaman >> 3 & 1
            kare_no = kare_no + 66
            CİSİM s, x, yy, kare_no, 2
            x2 = x + 8
            CİSİM s2, x2, yy, kare_no, 66
            EĞER durum = 1 VE dokunulmaz = 0 İSE
              m = x + 4
              EĞER FARK(px, m) < 9 VE FARK(py, yy) < 7 İSE
                ÇAĞIR can_kaybet()
              SON
            SON
          SON
        SON
      SON
    SONRAKİ

    ' --- ateş böceği (sprite 0) ---
    EĞER dokunulmaz > 0 İSE
      dokunulmaz = dokunulmaz - 1
    SON
    t = dokunulmaz & 4
    EĞER t = 0 İSE
      kare_no = zaman >> 2 & 1
      kare_no = kare_no + 64
      t = zaman >> 3 & 1
      t = t + yon
      CİSİM 0, px, py, kare_no, t
    DEĞİLSE
      GİZLE 0, 1
    SON

    ' --- ışık çubuğu (yalnız değişen karolar) ---
    EĞER enerji <> cizili İSE
      a = cizili >> 3
      b = enerji >> 3
      EĞER a > b İSE
        t = a
        a = b
        b = t
      SON
      EĞER a > 0 İSE
        a = a - 1
      SON
      EĞER b > 15 İSE
        b = 15
      SON
      İÇİN j = a KADAR b
        ÇAĞIR cubuk_karo(j)
      SONRAKİ
      cizili = enerji
    SON

    EĞER can = 0 İSE
      ÇIK
    SON
    BEKLE_KARE
  DÖNGÜ_SON
  ÇAĞIR bitti()
DÖNGÜ_SON
