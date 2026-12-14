# niri masaüstü — clean · retro · sakura

Fedora 43'te KDE Plasma'nın **yanında**, giriş ekranından ayrı bir oturum olarak seçilen,
sıfırdan yazılmış bir [niri](https://github.com/niri-wm/niri) masaüstü. **FreeBSD**'de de
çalışır (bkz. [FreeBSD](#freebsd)).

**Kendi bilgisayarına kurmak için** tek komut (bkz. [Kurulum](#kurulum-sıfırdan)); hangi sistemde
olduğunu sorar (Fedora, FreeBSD ya da başka) ve gerisini adım adım yapar:

```sh
fetch -qo - https://raw.githubusercontent.com/ArdaFA/niri-config/main/get.sh | sh     # FreeBSD
curl -fsSL https://raw.githubusercontent.com/ArdaFA/niri-config/main/get.sh | sh     # Fedora
```
 Fedora'da KDE Plasma ya
da GNOME, fark etmez; mevcut masaüstün olduğu gibi kalır. Lisans: [MIT](LICENSE).

- Bütün ayarlar bu repoda. GNU stow ile `~/.config` (ve `~/.local/bin`) altına symlink olarak bağlanır.
- KDE/GNOME ayarlarına, giriş ekranına ve varsayılan kabuğa dokunulmaz.
- Bilgisayardan bilgisayara değişenler (ekran ölçeği, klavye düzeni, imleç teması) repoda değil,
  her bilgisayarın kendi `~/.config/niri/local.kdl` dosyasında (bkz. [Kurulum](#bu-bilgisayara-özel-ayarlar-localkdl)).
- Renkler tek kaynaktan gelir: `theme` komutu (preset ya da duvar kağıdı).
- Font: Hack 14 px (Settings → Appearance → Font ile değişir; piksel font Departure Mono da
  katalogda). Pencereler arasında boşluk yok: döşeli pencereler birbirine ve
  ekran kenarına bitişik, köşeleri düz; yüzen pencereler 6 px yuvarlak. Hızlı ayarlar → **Window
  gaps** 12 px boşluğu ve yuvarlak köşeleri geri getirir. Animasyonlar kısa ve sekmesiz.
- **Arayüz İngilizce:** Saat, takvim, panel etiketleri, bildirimler, kilit ekranı, kısayol
  listesi ve komutların ekrana yazdıkları. Türkçe yalnızca bu README'de ve config dosyalarındaki
  açıklama satırlarında var. Yeni bir arayüz metni eklerken de İngilizce yaz.

---

## İçindekiler

1. [Hızlı başlangıç](#hızlı-başlangıç)
   - [Yenilikler (2 Aralık 2026)](#yenilikler-2-aralık-2026)
   - [Yenilikler (20 Kasım 2026)](#yenilikler-20-kasım-2026)
   - [Yenilikler (13 Kasım 2026)](#yenilikler-13-kasım-2026)
   - [Yenilikler (12 Kasım 2026)](#yenilikler-12-kasım-2026)
   - [Yenilikler (11 Kasım 2026)](#yenilikler-11-kasım-2026)
   - [Yenilikler (5 Kasım 2026)](#yenilikler-5-kasım-2026)
2. [Ayarlar uygulaması](#ayarlar-uygulaması)
3. [Arama (Alt+Space)](#arama-altspace)
4. [Kurulum (sıfırdan)](#kurulum-sıfırdan)
   - [FreeBSD](#freebsd)
5. [Hangi dosya neyi kontrol ediyor](#hangi-dosya-neyi-kontrol-ediyor)
6. [Oturum nasıl başlıyor](#oturum-nasıl-başlıyor)
7. [Renkler: `theme` komutu](#renkler-theme-komutu)
8. [Yeni preset eklemek](#yeni-preset-eklemek)
9. [Duvar kağıdı](#duvar-kağıdı)
10. [Otomatik düzen: AUTO / FREE](#otomatik-düzen-auto--free)
11. [Kısayollar](#kısayollar)
12. [Waybar modülleri](#waybar-modülleri)
13. [Hızlı ayarlar ve bildirimler](#hızlı-ayarlar-ve-bildirimler)
14. [Dock](#dock)
15. [Font](#font)
16. [Terminal renkleri](#terminal-renkleri)
17. [Terminal saydamlığı](#terminal-saydamlığı)
18. [Ekranlar](#ekranlar)
19. [Kilit ve boşta kalma](#kilit-ve-boşta-kalma)
20. [Bir şey bozulursa](#bir-şey-bozulursa)
21. [Her şeyi tamamen kaldırmak](#her-şeyi-tamamen-kaldırmak)
22. [Notlar](#notlar)

---

## Hızlı başlangıç

**Oturuma girmek:** Giriş ekranında oturum seçiciden **Niri**'yi seç, sonra şifreni gir
(GDM'de: kullanıcı adına tıkla → sağ alttaki ⚙️). Giriş ekranı son seçilen oturumu hatırlar.
Eski masaüstüne dönmek için aynı menüden **Plasma**'yı (ya da **GNOME**'u) seç.

| Kısayol | İş |
|---|---|
| `Super+Enter` | terminal (varsayılan: alacritty; `Super+S` → Default apps → Terminal) |
| `Super+Shift+Enter` | terminal (foot) |
| `Alt+Space` | arama: uygulama, pencere, dosya, ayar, hesap makinesi, emoji, renk, zamanlayıcı, `>` komut, Bluetooth/Wi-Fi/ses |
| `Super+Ctrl+V` | pano geçmişi: son kopyaladığın 50 şey (metin ve resim, ekran görüntüleri dahil) |
| `Print` | ekran görüntüsü (alan seç): panoya kopyalanır, diske yazılmaz; bildirimdeki **Save** kaydeder |
| `Super+S` | ayarlar: duvar kağıdı, renkler, monitör, gece ışığı, touchpad, klavye (Türkçe harfler), **kısayollar** (gör, değiştir, kendi kısayolunu ekle), kilit süresi, varsayılan uygulamalar |
| `Super+Q` | pencereyi kapat |
| `Super+Ctrl+Q` | donmuş uygulamayı zorla kapat (önce sorar) |
| `Super+?` (Almanca `Super+Shift+ß`, Türkçe Q `Super+Shift+*`, ABD `Super+Shift+/`) | ekranda kısa kısayol listesi |
| `Alt+Space` → `shortcuts` (ya da `kısayollar`) | **bütün** kısayollar, aranabilir pencere |
| `Super+Shift+E` | oturumu kapat |

**KDE içinde pencere olarak denemek:** Konsole'da `niri` yaz. Bu modda Mod tuşu **Alt**'tır.
Waybar, swaync gibi servisler bu modda başlamaz: onları yalnızca gerçek oturum açar.

### Yenilikler (14 Aralık 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Terminal renkleri** | `Super+S` → **Appearance** → **Terminal** → **Colors**: üç koyu şema ve her birinin altında açık ikizi (Ayu Mirage / Ayu Light, Catppuccin Mocha / Latte, Gruvbox Dark / Light), bir de **Desktop colors** (masaüstü temasının renkleri). Masaüstü temasından bağımsız: sistem koyu kalırken terminal açık olabilir. Alacritty ve foot ikisi de izler, açık pencereler anında değişir. Hızlı geçiş: `Alt+Space` → **Terminal light/dark** ya da `theme terminal toggle`. Varsayılan Ayu Mirage, yani Alacritty bugüne kadarki gibi görünür; foot da artık bu seçimi izler (eskisi gibi temayı izlesin istersen: Desktop colors). | [Terminal renkleri](#terminal-renkleri) |

### Yenilikler (9 Aralık 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Dolphin de seçili terminali açar** | niri'de Dolphin'in sağ tık → **Open Terminal Here**'ı ve terminalde çalışan uygulamalar (Dolphin'de bir metin dosyasını `nvim` ile açmak gibi) artık `Super+S` → **Default apps** → **Terminal**'deki seçimi açar. KDE oturumundaki terminal ayarı değişmez. Bir sonraki girişte geçerli olur. | [Hangi dosya…](#servisler-ve-yardımcılar) |

### Yenilikler (8 Aralık 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Terminali seç** | `Super+S` → **Default apps** → **Terminal**: kurulu terminallerden birini seç (Alacritty, foot, Konsole, Ptyxis…). `Super+Enter`, aramanın açtığı terminaller (`>` komutu, Wi-Fi parolası, `nvim` gibi terminal uygulamaları), dock ve paneldeki `UPD` / hata göstergesi hep onu açar. `Super+Shift+Enter` yine foot. | [Ayarlar](#ayarlar-uygulaması) |

### Yenilikler (7 Aralık 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Donmuş uygulamayı zorla kapat** | `Super+Ctrl+Q`: odaktaki pencerenin programını bitirir. `Super+Q` donmuş bir uygulamayı kapatamaz (yalnızca "kapan" der, cevap gelmez). Önce sorar (`Enter` kapatır, `Esc` vazgeçer), sonra programa kapanmasını söyler; 2 saniyede kapanmazsa zorla bitirir. O programın **bütün** pencereleri kapanır (ör. bütün Brave pencereleri; Brave açılınca sekmeleri geri getirir). X11 uygulamalarında çalışmaz, çünkü hepsi tek süreçten geçer. | [Genel](#genel) |

### Yenilikler (4 Aralık 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Ekran görüntüleri yalnızca panoya** | `Print` ile aldığın görüntü artık `~/Pictures/Screenshots`'a kendiliğinden kaydedilmez, yalnızca panoya kopyalanır. Sağ üstte önizlemeli bir bildirim çıkar: **Save** kaydeder, **Edit** (ya da bildirime tıklamak) swappy'de açar. Son 10 görüntü oturum boyunca RAM'de durur. | [Ekran görüntüsü](#ekran-görüntüsü) |
| **Pano geçmişinde resimler** | `Super+Ctrl+V` artık resimleri de tutar (ekran görüntüleri, tarayıcıda "Copy image"): küçük önizlemeyle görünür, `Enter` tekrar kopyalar, `Ctrl+Enter` kaydeder. En fazla 10 resim / 30 MB, yine yalnızca RAM'de. | [Pano geçmişi](#pano-geçmişi-superctrlv) |
| **Fare tuşları da kısayol olur** | `Super+S` → **Shortcuts**: tuş kutusu açıkken farenin orta, geri ya da ileri tuşuna bas (`Super`/`Ctrl`/`Alt` ile de). Başka bir fare tuşuna basınca numarasını söyler. | [Kısayolları değiştirmek](#kısayolları-değiştirmek-ayarlar--shortcuts) |
| **Kısayollar ayarlarda** | `Super+S` → **Shortcuts**: bütün kısayollar, aranabilir. Bir tuşa tıkla, yenisine bas; başka bir kısayolun tuşuysa sorar. **Add shortcut**: bir uygulamaya ya da komuta kendi kısayolunu ver. Repodaki `binds.kdl` değişmez. | [Kısayolları değiştirmek](#kısayolları-değiştirmek-ayarlar--shortcuts) |

### Yenilikler (2 Aralık 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Dock** | Alt kenarda en çok kullandığın uygulamalar. Yalnızca gerekince görünür: boş workspace'te, genel bakışta (`Super+O`) ve fareyi alt kenara itince; pencerelerden yer almaz. Sağ tık → **Pin to dock**. | [Dock](#dock) |
| **Boşluksuz düzen** | Pencereler arasında ve ekran kenarında boşluk yok, döşeli pencerelerin köşeleri düz. Hızlı ayarlar → **Window gaps** eski görünümü (12 px, yuvarlak köşeler) geri getirir. | [Hızlı ayarlar](#hızlı-ayarlar-ve-bildirimler) |
| **Harici monitörde boş şerit** | Monitör takılınca üstte bar yüksekliğinde boş bir şerit kalıyordu (Waybar yeni ekranda barı çizmiyordu). Artık monitör takılınca Waybar ve dock kendiliğinden yenilenir. | [Ekranlar](#ekranlar) |
| **Restart / Shut down** | Hızlı ayarlardaki Restart, Shut down ve Night light düğmeleri bu bilgisayarda hiçbir şey yapmıyordu (`session` bağlantısı eksikti). Düzeldi; `./check.sh` artık bağlanmamış dosyaları gösterir. | [Hızlı ayarlar](#hızlı-ayarlar-ve-bildirimler) |
| **Varsayılan font: Hack** | Panel, terminal, arama, menüler, bildirimler ve kilit ekranı Hack 14 px (önceden Departure Mono 11 px). Piksel görünüme dönmek: `Super+S` → Appearance → Font → Departure Mono ya da `font set departure`. | [Font](#font) |
| **Hızlı ayarlar düzeni** | Düğmeler iki sütunda anlamlı çiftler: Power saver · Performance, Auto layout · Window gaps … | [Hızlı ayarlar](#hızlı-ayarlar-ve-bildirimler) |

### Yenilikler (20 Kasım 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **FreeBSD desteği** | `./install.sh` → **FreeBSD**: paketler (pkg), fontlar, sistem ayarları (seatd, D-Bus, grafik sürücüsü, gruplar; sorarak, root ile), bağlantılar ve tema. niri metin konsolundan `~/.local/bin/niri-start` ile açılır. systemd olmadığı için servisleri niri'nin başlattığı `session` yöneticisi açar. Ses, parlaklık ve ağ için panelde FreeBSD'ye özel modüller. | [FreeBSD](#freebsd), [Oturum nasıl başlıyor](#oturum-nasıl-başlıyor) |
| **Etkileşimli kurulum** | `./install.sh` sistemi sorar (Fedora / FreeBSD / Other), eksik paketleri gösterip kurmayı önerir, fontları resmi sürümlerden indirip doğrular, wallust'u kurar. Elle adım gerekmiyor. | [Kurulum](#kurulum-sıfırdan) |
| **Terminal saydamlığı yeni yerde** | foot 1.26 renk bölümünün adını değiştirdi (`[colors]` → `[colors-dark]`), 1.28 eski adı kaldırdı. Renkler ve saydamlık artık `theme`'in ürettiği dosyada, kurulu foot'a uygun adla. Değer Settings'te tutuluyor; repo'daki `foot.ini`'de `alpha=` satırı yok. | [Terminal saydamlığı](#terminal-saydamlığı) |

### Yenilikler (13 Kasım 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Font seçici** | `Super+S` → **Appearance** → **Font**: her karo fontun kendi yüzüyle çizilmiş bir önizlemedir; tek dokunuş terminal, panel, arama, menüler, bildirimler ve kilit ekranını değiştirir. Katalog: Departure Mono (pixel), JetBrains Mono (clean), IBM Plex Mono (retro), Cozette (pixel), Monocraft (fütüristik), Monaspace Neon (fütüristik) ve Hack (alacritty'nin Ptyxis görünümünün italik yüzü). Komut satırından: `font list` / `font set <ad>` / `font pick`. | [Font](#font), [Ayarlar uygulaması](#ayarlar-uygulaması) |

### Yenilikler (12 Kasım 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Alacritty: Ptyxis görünümü** | `Super+Enter` ile açılan varsayılan terminal artık Terminal uygulamasıyla (Ptyxis) aynı görünümde: Ayu Mirage paleti, Hack italik 11 punt, ince yanıp sönen imleç, opak zemin. Renkler temadan değil kendi config'inden gelir; duvar kağıdı değişse de görünüm sabit kalır. | [Hangi dosya…](#hangi-dosya-neyi-kontrol-ediyor), [Font](#font) |
| **Alacritty varsayılan terminal** | `Super+Enter` artık alacritty açar; foot `Super+Shift+Enter`'a taşındı. Paneldeki `UPD` güncellemesi ve aramanın açtığı terminaller (`>` komutu, Wi-Fi parolası, uçbirim isteyen uygulamalar) de alacritty oldu. XDG tarafında da varsayılan: `x-scheme-handler/terminal=Alacritty.desktop`. | [Genel](#genel), [Arama](#arama-altspace) |

### Yenilikler (11 Kasım 2026)

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Alacritty terminali** | `Super+Shift+Enter`: foot'un GPU ile çizilen ikizi — aynı Departure Mono 11 px, aynı 12 px kenar boşluğu, aynı saydamlık + niri bulanıklığı, aynı tema renkleri (tek fark: paket, `sudo dnf install alacritty`). Tema değişince açık pencereler anında renk alır. | [Hangi dosya…](#hangi-dosya-neyi-kontrol-ediyor), [Terminal saydamlığı](#terminal-saydamlığı) |

### Yenilikler (5 Kasım 2026)

Bir gecede eklenenler. Hepsi niri oturumunda çalışıyor, KDE'ye dokunmuyor, yeni paket istemiyor.
Ayrıntılar ilgili bölümlerde.

| Ne | Nasıl kullanılır | Bölüm |
|---|---|---|
| **Arama düzeltmesi** | Esc ya da Enter ile kapattıktan sonra pencere bazen her açılışta anında kapanıyordu. Sebep: pencere tuş bırakılmadan kapanınca GTK'nın tuş tekrarı arka planda durmadan sahte Esc üretiyordu. Artık pencere önce klavyeyi bırakıyor, sonra kapanıyor. | [Arama](#arama-altspace) |
| **Pano geçmişi** | `Super+Ctrl+V`: son 50 kopyalama, yazarak ara, `Enter` tekrar kopyalar. RAM'de durur, parola yöneticisi kopyaları kaydedilmez. | [Pano geçmişi](#pano-geçmişi-superctrlv) |
| **Varsayılan uygulamalar** | `Super+S` → **Default apps**: tarayıcı, dosya yöneticisi, resim, PDF, video, müzik, arşiv, e-posta. Yalnızca niri'de geçerli. | [Ayarlar](#ayarlar-uygulaması) |
| **Aramada renk** | `#f4a7b9` / `rgb(…)` / `hsl(…)` yaz: örnek + üç biçim. `pick color`: ekrandan renk al. | [Arama](#arama-altspace) |
| **Aramada komut** | `> komut`: terminalde çalıştırır (`Ctrl+Enter` arka planda); yalnızca `>` son komutlar. | [Arama](#arama-altspace) |
| **Zamanlayıcı** | `timer 10m tea`, `remind me in 20 min to stretch`. Süre dolunca sesli bildirim; panelde `TMR 4:32` geri sayım. | [Arama](#arama-altspace) |
| **Cihazlar aramada** | `bluetooth` / kulaklığın adı → bağlan; `wifi` / ağın adı → bağlan; `sound` → ses çıkışını seç. | [Arama](#arama-altspace) |
| **Pencere kapatma** | Aramada bir pencere seçiliyken `Ctrl+Enter` onu kapatır. | [Arama](#arama-altspace) |
| **Pil uyarıları** | %20'de "Battery low", %5'te kalıcı "critically low"; şarja takınca kaybolur. | [Bildirimler](#hızlı-ayarlar-ve-bildirimler) |
| **USB disk bildirimi** | Disk takılınca **Open** / **Eject** düğmeli bildirim; aramada `eject`. | [Bildirimler](#hızlı-ayarlar-ve-bildirimler) |
| **Ekran paylaşırken** | Açılır bildirimler bekletilir (panelde `QUIET`); parola yöneticisi, arama penceresi ve bildirimler yayında siyah görünür. | [Bildirimler](#hızlı-ayarlar-ve-bildirimler) |
| **Güncellemeler** | Panelde `UPD 47`: tıkla → terminalde dnf + Flatpak güncellemesi (onayı sen verirsin). | [Waybar modülleri](#waybar-modülleri) |
| **Türkçe harfler** | `Super+S` → **Keyboard** → *Turkish letters* (yalnızca sistemin klavye düzeni Almancaysa görünür): Alman klavyede `AltGr+S/G/I/C` → ş ğ ı ç (`Shift` ile Ş Ğ İ Ç). Başka hiçbir tuş değişmez. Varsayılan kapalı. | [Ayarlar](#ayarlar-uygulaması) |
| **Otomatik gece ışığı** | `Super+S` → Displays → **Turn on automatically**: 19:00'da açılır, 07:00'de kapanır. Varsayılan kapalı. | [Hızlı ayarlar](#hızlı-ayarlar-ve-bildirimler) |
| **Auto açık/koyu renkler** | `Super+S` → Appearance → Wallpaper colors → **Auto**: 07:00 açık, 19:00 koyu. Varsayılan kapalı. | [Renkler](#renkler-theme-komutu) |
| **Video PiP** | Tarayıcıdaki resim-içinde-resim videosu sağ altta küçük yüzen pencere olarak açılır. | [Hangi dosya…](#hangi-dosya-neyi-kontrol-ediyor) |

---

## Ayarlar uygulaması

Sık değiştirilen ayarlar için kısayol ya da dosya ezberlemek gerekmesin diye küçük bir pencere.
Açmak için: **`Super+S`**, uygulama başlatıcıda **Settings** ya da hızlı ayarlar → `Settings ▼` →
All settings. Her değişiklik anında uygulanır, "Apply" düğmesi yok. `Esc` kapatır.

| Sayfa | İçinde |
|---|---|
| **Appearance** | Duvar kağıdı (küçük resimlerle; *Add…* kendi resmini `wallpapers/`'a kopyalar), renkler (bir preset ya da *From wallpaper*; duvar kağıdından gelen renklerin açık/koyu hali ya da *Auto*: gündüz açık, akşam koyu), **font** (karo önizlemeleriyle; tek seçim terminal, panel, arama, menüler, bildirimler ve kilit ekranı), **terminal renkleri** (koyu ve açık şemalar ya da masaüstünün renkleri; temadan bağımsız) ve terminal saydamlığı |
| **Displays** | Harici monitörün laptopa göre yeri (`Super+P` ile aynı, her monitör hatırlanır), gece ışığı, sıcaklığı ve **Turn on automatically** (19:00'da açılır, 07:00'de kapanır) |
| **Touchpad** | Dokunarak tıklama, doğal kaydırma, imleç hızı |
| **Keyboard** | **Turkish letters** (yalnızca sistemin düzeni Almancaysa görünür; Türkçe klavyede zaten gerek yok): Almanca düzen aynen kalır, ek olarak `AltGr+S` → ş, `AltGr+G` → ğ, `AltGr+I` → ı, `AltGr+C` → ç; `Shift` eklersen Ş Ğ İ Ç. Hemen yanında deneme kutusu. Tuş tekrarı: bekleme süresi ve hızı. |
| **Shortcuts** | Bütün kısayollar, aranabilir. Tuşa tıkla → yeni tuşlara bas; **Add shortcut** ile kendi kısayolun (uygulama ya da komut). Ayrıntı: [Kısayolları değiştirmek](#kısayolları-değiştirmek-ayarlar--shortcuts) |
| **Screen lock** | Kaç dakika boşta kalınca kilitlensin (ekran 30 sn sonra kapanır) |
| **Default apps** | Hangi uygulama açsın: web bağlantıları, klasörler, terminal, metin, resim, PDF, video, müzik, arşiv, e-posta. Liste o türü açabilen kurulu uygulamalardan gelir (terminalde: kurulu terminaller). |

Uygulama yalnızca bir ön yüz. Ayarlar yine aynı yerlerde duruyor ve komut satırından da
değiştirilebiliyor:

| Ayar | Nereye yazılır |
|---|---|
| Duvar kağıdı, renkler | `theme` komutu (bkz. [Renkler](#renkler-theme-komutu)) |
| Terminal renkleri | `theme terminal <ad>`; seçim `~/.local/state/theme/state.json` → `"terminal"` (bkz. [Terminal renkleri](#terminal-renkleri)) |
| Monitörün yeri | `displays` komutu (bkz. [Ekranlar](#ekranlar)) |
| Gece ışığı aç/kapa | `night-light` komutu |
| Font | `font` komutu: repodaki config'lerdeki font satırlarını yazar; kayıtlı seçim `~/.local/state/font.json` (bkz. [Font](#font)) |
| Terminal saydamlığı | `~/.local/state/settings/settings.json` → `terminal_opacity`; `theme` onu foot'un renk dosyasına (`~/.local/state/theme/foot.ini`) `alpha=` olarak yazar, uygulama da kaydırınca o satırı hemen değiştirir. Alacritty, Ptyxis görünümüyle opak; istersen aynı ayarı `alacritty/.config/alacritty/alacritty.toml` → `opacity =` satırından elle ver (bkz. [Terminal saydamlığı](#terminal-saydamlığı)) |
| Touchpad, klavye | `~/.local/state/settings/niri.kdl`. Klavye bloğu yalnızca varsayılandan farklıysa yazılır. Klavye düzeni sistemden gelir (`localectl status`); yalnızca *Turkish letters* açıksa `layout "de"` + `variant "tr"` yazılır (xkb'deki hazır *Turkish (Germany)* düzeni, sistemdeki ek seçenekler korunur). Yalnızca niri'de geçerli; KDE ve giriş ekranı kendi ayarında kalır. `config.kdl` bunu `input.kdl` ve `local.kdl`'den sonra okur; niri touchpad bloklarını birleştirmediği için uygulamada bir kez touchpad ayarı değiştirince `input.kdl`'deki touchpad bloğu yerine bu geçerli olur. |
| Kısayollar | `~/.local/state/settings/shortcuts.json` (kayıt) ve ondan üretilen `~/.local/state/settings/binds.kdl`. `config.kdl` bunu `binds.kdl`'den sonra okur; aynı tuş sonrakinde geçerli olur. Repodaki `binds.kdl`'ye dokunulmaz. Hepsini geri almak: `shortcuts reset`. |
| Kilit süresi, gece ışığının sıcaklığı ve otomatiği | `~/.local/state/settings/services.env`. `swayidle.service` ve `night-light.service` okur; dosya yoksa servis dosyalarındaki varsayılanlar geçerli (5 dk, 4000 K). |
| Varsayılan uygulamalar | `~/.config/niri-mimeapps.list`. XDG kuralı: `XDG_CURRENT_DESKTOP=niri` olan oturum bu dosyayı `mimeapps.list`'ten önce okur, KDE hiç okumaz. Yani KDE'deki seçimlerin değişmez; niri'de seçmediğin türler KDE'deki gibi kalır. Bir kategori seçilince o uygulamanın desteklediği bütün türleri yazılır (ör. Images → png, jpeg, webp…). Elle de düzenlenebilir; silersen niri yine KDE'nin seçimlerine döner. (Eskiden elle eklenen `x-scheme-handler/terminal=…` satırını hiçbir şey okumuyor; terminal aşağıdaki dosyada.) |
| Varsayılan terminal | `~/.config/niri-xdg-terminals.list`: satır başına bir `.desktop` kimliği (ör. `foot.desktop`), kurulu olan ilki geçerli; dosya yoksa alacritty, o da yoksa foot. `terminal` komutu (`bin/.local/bin/terminal`) okur: `Super+Enter`, arama, dock, panel hep onunla açar. Biçim xdg-terminal-exec'inki: `sudo dnf install xdg-terminal-exec` kurarsan GTK uygulamaları da (ör. Nautilus'ta bir metin dosyasını `nvim` ile açınca) bu terminali kullanır; kurmazsan GLib kendi sırasıyla Ptyxis açar. KDE uygulamaları (Dolphin'in *Open Terminal Here*'ı) niri'de de `terminal`'i açar: `niri.service.d/xdg-config-dirs.conf` niri'ye `~/.config/niri/xdg/kdeglobals` katmanını ekler; KDE'nin kendi ayarına (`~/.config/kdeglobals`) dokunulmaz, KDE oturumu eskisi gibi kendi seçtiğin terminali açar. |

- **Hafif:** tek dosya (`bin/.local/bin/settings`, Python + GTK3, yeni paket gerektirmez).
  Yarım saniyede açılır, açıkken ~90 MB (boş bir GTK3 penceresi zaten ~67 MB), kapalıyken hiç
  çalışmaz. Duvar kağıtlarının küçük resimleri ilk açılışta arka planda üretilir,
  `~/.cache/settings/`'te saklanır.
- **Temayla birlikte değişir:** renkleri temanın paletinden alır; tema değişince kendisi de
  anında yeni renklere geçer.
- **Komut satırından belli bir sayfa:** `settings displays` (ya da `appearance`, `touchpad`,
  `keyboard`, `shortcuts`, `lock`, `apps`). Pencere zaten açıksa yenisi açılmaz, o sayfaya geçer.
- Bilerek olmayanlar: Wi-Fi, Bluetooth, ses (hızlı ayarlar ve kendi pencereleri var), klavye
  düzeni. Bunlar için dosyalar: [Hangi dosya neyi kontrol ediyor](#hangi-dosya-neyi-kontrol-ediyor).

---

## Arama (Alt+Space)

`Alt+Space` (ya da `Super+Space`) ekranın üstünde tek bir arama kutusu açar. Yazdıkça sonuçlar
gruplar hâlinde gelir; en uygun olan seçili durur, `Enter` açar.

| Yazınca | Çıkan | `Enter` |
|---|---|---|
| uygulama adı, türü ya da baş harfleri (`brave`, `browser`, `vsc`) | **Applications**: en çok ve en son açtıkların üstte | açar |
| pencere başlığı ya da uygulaması | **Windows**: açık pencereler | o pencereye geçer; `Ctrl+Enter` pencereyi kapatır |
| `night`, `wifi`, `lock`, `restart`, `nord`, `monitor`, `screenshot`… | **Settings & actions**: Settings sayfaları, renk temaları, duvar kağıtları, monitörün yeri, hızlı ayar düğmeleri (açık/kapalı yazar), ekran görüntüsü, oturum | uygular / aç-kapa yapar |
| `bluetooth`, `headphones`, cihazın adı (`hd 450`) | **Devices**: eşleşmiş Bluetooth cihazları (bağlı mı yazar) | bağlanır / bağlantıyı keser (Bluetooth kapalıysa açar); sonucu bildirir |
| `wifi`, ağın adı (`eduroam`) | **Devices**: çevredeki Wi-Fi ağları (sinyal %, bağlı olan) ve *Scan for Wi-Fi networks* | bağlanır: kayıtlı ağa doğrudan, açık ağa doğrudan, şifreli yeni ağda şifreyi terminalde sorar |
| `sound`, `speakers`, `microphone` | **Devices**: ses çıkışları ve mikrofonlar (hangisi kullanımda) | o cihazı varsayılan yapar |
| dosya ya da klasör adının bir parçası (en az 3 harf) | **Files**: önce son açtıkların, sonra ev klasöründeki her şey | açar; `Ctrl+Enter` klasöründe gösterir |
| `2*(3+4)`, `5 km to mi`, `100 usd to eur`, `20% of 80`, `sqrt(2)` | **Calculator**: sonuç en üstte | sonucu kopyalar |
| `:` ile başlayan kelime (`:smile`, `:heart`) | **Emoji** | kopyalar (`Ctrl+V` ile yapıştır) |
| renk: `#f4a7b9`, `#fab`, `rgb(244 167 185)`, `hsl(346, 78%, 81%)` | **Color**: renk örneği ve hex / rgb / hsl hali | seçilen biçimi kopyalar |
| `pick color` | **Pick color** eylemi: imleç seçiciye döner, ekranda bir yere tıkla (`Esc` vazgeçer) | rengin hex'ini kopyalar, bildirimde gösterir |
| `timer 10m tea`, `timer 1h30m`, `remind me in 20 min to stretch` | **Timers**: zamanlayıcı başlat; yalnızca `timer` yazınca çalışanlar ve kalan süreleri | başlatır; çalışan bir zamanlayıcıda `Enter` iptal eder |
| `>` ile başlayan komut (`> sudo dnf upgrade`, `> htop`) | **Run a command**; yalnızca `>` yazınca son çalıştırdıkların | varsayılan terminalde senin kabuğunla çalıştırır, bitince terminal açık kalır; `Ctrl+Enter` arka planda, pencere açmadan |
| `github.com` gibi bir adres | **Web**: adresi açar | |
| herhangi bir şey | **Web**: en altta *Search the web* | tarayıcıda arar |

- **Tuşlar:** `↑`/`↓` (ya da `Tab`, `Ctrl+N`/`Ctrl+P`) seçer, `Enter` açar, `Ctrl+Enter` dosyayı
  klasöründe gösterir, `Esc` ya da kutunun dışına tıklamak kapatır. Hiçbir şey yazmadan açınca
  bütün uygulamalar listelenir (sık kullandıkların üstte).
- **Dosya araması** Fedora'nın `plocate` dizinini kullanır; bütün diski tarayan dizin günde bir
  kez güncellenir (`plocate-updatedb.timer`). Yani bugün oluşturduğun bir dosya yarın bulunur,
  açtığın dosyalar ise hemen (son açılanlar listesinden). Gizli klasörler (`.cache`, `.git`…)
  ve derleme klasörleri (`node_modules`, `target`, `build`…) aranmaz.
- **Hesap makinesi:** basit işlemleri anında kendisi yapar; birim, kur, yüzde ve fonksiyonlar için
  `qalc` (paket: `qalculate`) kullanır. Döviz kurları haftada bir güncellenir. Bir şeyin kesin
  hesap olarak alınmasını istersen başına `=` koy: `=pi`.
- **Cihazlar:** Bluetooth, Wi-Fi ve ses cihazlarının listesi ilk harfi yazınca bir kez okunur
  (`pactl`, `bluetoothctl`, `nmcli`; ~0.2 sn, tek süreç). Pencere boşta beklerken hiçbir şey
  sorulmaz. Wi-Fi listesi NetworkManager'ın son taramasıdır; yeni ağlar için
  *Scan for Wi-Fi networks*.
- **Zamanlayıcı:** süre dolunca kalıcı bir bildirim ve alarm sesi gelir. Birimler `s`, `min`,
  `h`; birimsiz sayı dakikadır (`timer 5 pasta`), en fazla 24 saat. Her zamanlayıcı systemd'nin
  kullanıcı zamanlayıcısıdır (`launcher-timer-*.timer`): arama penceresi kapansa ya da yeniden
  başlasa da çalışır, oturumu kapatınca silinir. Komut satırından:
  `systemctl --user list-timers 'launcher-timer-*'`. systemd olmayan sistemde (FreeBSD) her
  zamanlayıcı niri'nin başlattığı, saniyede bir saate bakan küçük bir kabuktur; iptal etmek
  `$XDG_RUNTIME_DIR/launcher-timers/` altındaki dosyasını silmektir (aramadaki Cancel bunu yapar).
  Çalışan zamanlayıcının geri sayımı panelde görünür (`TMR 4:32`).
- **Web araması:** Brave Search. Değiştirmek için `bin/.local/bin/launcher` → `SEARCH_URL`.
- **Hafif ve hızlı:** pencere arka planda hazır bekler (`launcher.service`), `Alt+Space` ona yalnızca
  bir sinyal gönderir; bu yüzden basar basmaz açılır. Beklerken yaklaşık 45 MB bellek kullanır,
  işlemci kullanmaz. Servis çalışmıyorsa `Alt+Space` eskisi gibi fuzzel'i açar.
- Sık kullanılan uygulama, emoji ve `>` komut kayıtları: `~/.local/state/launcher/history.json`.
  Silersen sıralama sıfırlanır. (Komut geçmişi kabuk geçmişi gibidir: içine parola yazdığın
  bir komutu `>` ile çalıştırma.)

### Pano geçmişi (Super+Ctrl+V)

`Super+Ctrl+V` aynı pencereyi **pano modunda** açar: son kopyaladıkların (metin ve resim), en
yenisi üstte. Yazarak içinde ara, `Enter` seçileni tekrar panoya koyar, sonra `Ctrl+V` ile
yapıştır. Resimler küçük önizlemeyle görünür; resimde `Ctrl+Enter` onu `~/Pictures/Screenshots`'a
kaydeder. Resimleri aramak için `image` (ya da `screenshot`, `resim`) yaz.
Arama açıkken `Super+Ctrl+V` pano moduna geçer; aramada "clipboard" yazıp **Clipboard history**
seçmek de aynı şeyi yapar. (`Super+V` niri'nin "pencereyi yüzdür" kısayolu, o yüzden `Ctrl` var.)

- **Ne kaydedilir:** en fazla 50 kayıt. Metin en fazla 64 KB. Resimler (ekran görüntüleri,
  tarayıcıda "Copy image", resim düzenleyicileri): en fazla 10 tane, hepsi birlikte en fazla 30 MB;
  yenisi gelince en eskisi düşer. Aynı şeyi tekrar kopyalarsan yeni kayıt açılmaz, eskisi en
  üste çıkar. Kopyalanan hem metin hem resim sunuyorsa (ör. LibreOffice'te hücreler) metin
  kaydedilir. Dosya yöneticisinde bir dosyayı kopyalamak resmi değil, yolunu kaydeder.
- **Gizlilik:** geçmiş, resimler dahil, diske yazılmaz. `$XDG_RUNTIME_DIR/clipboard/` RAM'dedir; oturumu kapatınca
  ya da bilgisayarı yeniden başlatınca silinir. Dosya yalnızca sana okunur (`600`). Parola
  yöneticilerinin "gizli" diye işaretlediği kopyalamalar (KeePassXC, KDE Wallet…) hiç
  kaydedilmez. Hemen silmek için aramada **Clear clipboard history** ya da `clipboard clear`.
- **Nasıl çalışıyor:** `clipboard-history.service` arka planda `wl-paste --watch` çalıştırır; her
  kopyalamada `clipboard store` sunulan türlere bakıp metni ya da resmi geçmişe ekler (resmin
  yanına launcher'ın gösterdiği küçük bir önizleme yazar). Pencere `launcher`'ın kendisi
  (`SIGUSR2` ile pano modunda açılır), ayrı bir program yok. KDE oturumunda çalışmaz; orada
  KDE'nin kendi pano geçmişi (Klipper) var.

---

## Kurulum (sıfırdan)

**Fedora** (43; KDE Plasma ya da GNOME fark etmez) ve **FreeBSD** (15.1) için. Başka bir
sistemde de ayarlar bağlanır, ama programları kendin kurarsın. niri'ye **ilk kez girmeden önce**
kurmak en kolayı: niri ilk açılışta kendi varsayılan ayar dosyasını yazar, o zaman kurulum onu
yedeğe taşımayı sorar.

```sh
fetch -qo - https://raw.githubusercontent.com/ArdaFA/niri-config/main/get.sh | sh     # FreeBSD
curl -fsSL https://raw.githubusercontent.com/ArdaFA/niri-config/main/get.sh | sh     # Fedora
```

[`get.sh`](get.sh) git yoksa önce onu kurar (yönetici şifreni sorar), repoyu `~/dotfiles`'a
indirir (zaten varsa günceller) ve `./install.sh`'yi başlatır. Elle yapmak istersen aynısı:

```sh
git clone https://github.com/ArdaFA/niri-config.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Kurulum sırayla şunları yapar ve her adımda ne yaptığını yazar:

1. **Sistem:** Fedora / FreeBSD / Other diye sorar. Bilgisayara bakıp tahmin eder; `Enter` yeter.
2. **Paketler:** Eksik olanları listeler ve kurmayı önerir. Şifreyi `sudo` sorar (yoksa `doas`,
   o da yoksa `su` ile root şifresi). Hayır dersen kurulum komutunu yazar, kendin çalıştırırsın.
3. **Fontlar:** Departure Mono, Cozette Vector, Monocraft ve Monaspace Neon'dan eksik olanları
   resmi sürümlerden `~/.local/share/fonts`'a indirir ve SHA-256 özetlerini doğrular.
4. **wallust** (duvar kağıdından renk): Fedora'da `cargo` ile derlemeyi önerir (birkaç dakika),
   FreeBSD'de paketten gelir.
5. **Yalnızca FreeBSD, sistem ayarları:** seatd, D-Bus, grafik sürücüsü, `video` ve `operator`
   grupları. Root gerekir: önce ne yapacağını listeler ve sorar (bkz. [FreeBSD](#freebsd)).
6. **Bağlantılar:** Repo'daki ayar dosyalarını GNU stow ile `~/.config` ve `~/.local/bin` altına
   bağlar. Aynı adda dosyaların varsa (ör. kendi `foot.ini`'n ya da niri'nin varsayılan
   config'i) listeler ve `~/.local/state/dotfiles-backup/<tarih>/` altına taşımayı sorar.
7. **`local.kdl`:** Bu bilgisayara özel ayarlar (bkz. [aşağıda](#bu-bilgisayara-özel-ayarlar-localkdl)).
   Sistemin klavye düzeni okunamıyorsa (FreeBSD) düzeni sorar: `us`, `de`, `tr`, `tr f` …
8. **Servisler:** systemd'li sistemde `niri.service.wants/` altına kaydeder. systemd yoksa
   (FreeBSD) bir şey gerekmez: niri açılınca kendisi başlatır.
9. **Tema** dosyalarını üretir. İlk kurulumda varsayılan duvar kağıdı (`wallpapers/corner.jpg`)
   seçilir ve renkler ondan üretilir; wallust yoksa aynı fotoğraf sakura renkleriyle.

Sonra:

- **Fedora:** oturumu kapat ve giriş ekranında **Niri**'yi seç (bkz. [Hızlı başlangıç](#hızlı-başlangıç)).
- **FreeBSD:** metin konsolunda giriş yap ve `~/.local/bin/niri-start` yaz (bkz. [FreeBSD](#freebsd)).

İlk iş `Super+?` ile kısayol listesine, `Super+S` ile ayarlara bak. `./check.sh` bütün
config'leri programları çalıştırmadan doğrular.

| Komut | Ne yapar |
|---|---|
| `./install.sh --backup` | Aynı adda dosyaları sormadan yedeğe taşır (tek komutla: `… \| sh -s -- --backup`) |
| `./install.sh --os fedora` (`freebsd`, `other`) | Sistemi sormaz |
| `./install.sh --yes` | Her soruya varsayılan cevabı verir (paket kurulumu ve root işleri dahil) |
| `./install.sh --skip-packages`, `--skip-fonts` | O adımı atlar |
| `./install.sh uninstall` | Bağlantıları ve servis kayıtlarını kaldırır (bkz. [Her şeyi tamamen kaldırmak](#her-şeyi-tamamen-kaldırmak)) |

`install.sh` tekrar tekrar çalıştırılabilir; kurulu olanları atlar. Repo'ya yeni dosya
eklediğinde de yeniden çalıştır.

<details>
<summary>Fedora'da kurulumun yaptıkları, elle yapmak istersen</summary>

```bash
# 1) Paketler — hepsi resmi Fedora reposundan (sudo gerekir)
sudo dnf install --setopt=install_weak_deps=False \
    niri xwayland-satellite foot alacritty stow brightnessctl playerctl \
    waybar fuzzel SwayNotificationCenter mako swaylock swayidle swaybg \
    jetbrains-mono-fonts ibm-plex-mono-fonts source-foundry-hack-fonts \
    network-manager-applet pavucontrol blueman cargo wlsunset \
    swappy wf-recorder slurp qalculate \
    xdg-desktop-portal-gnome xdg-desktop-portal-gtk nautilus \
    python3-gobject python3-pillow gtk-layer-shell jq

# 1b) Yalnızca KDE Plasma kurulu DEĞİLSE (ör. Fedora Workstation/GNOME):
#     yönetici şifresi soran pencere için bir polkit ajanı
sudo dnf install mate-polkit

# 2) wallust — duvar kağıdından renk üretir (resmi repoda yok; crates.io'dan derlenir)
cargo install --locked wallust          # → ~/.cargo/bin/wallust

# 3) Departure Mono — resmi sürüm, SIL OFL 1.1
mkdir -p /tmp/dm && cd /tmp/dm
curl -fLO https://github.com/rektdeckard/departure-mono/releases/download/v1.500/DepartureMono-1.500.zip
echo "bf3e48059aeef4617ec585bdea81dcc3491c576b3e7a472f52faf40e09ee5c3a  DepartureMono-1.500.zip" | sha256sum -c
unzip -q DepartureMono-1.500.zip
install -D -m 644 -t ~/.local/share/fonts/DepartureMono \
    DepartureMono-1.500/DepartureMono-Regular.otf DepartureMono-1.500/LICENSE
fc-cache -f

# 3b) Katalogdaki diğer fontlar — Settings → Appearance → Font'un karoları için
#     (JetBrains Mono, IBM Plex Mono ve Hack yukarıdaki dnf listesinde;
#      Cozette, Monocraft ve Monaspace Neon resmi repoda yok, GitHub'dan)
mkdir -p /tmp/fonts && cd /tmp/fonts
curl -fLO https://github.com/the-moonwitch/Cozette/releases/download/v.1.30.0/CozetteVector.ttf
curl -fLO https://github.com/the-moonwitch/Cozette/releases/download/v.1.30.0/CozetteVectorBold.ttf
curl -fLO https://github.com/the-moonwitch/Cozette/releases/download/v.1.30.0/LICENSE && mv LICENSE LICENSE-Cozette
curl -fLO https://github.com/IdreesInc/Monocraft/releases/download/v4.2.1/Monocraft.ttc
curl -fLO https://github.com/githubnext/monaspace/releases/download/v1.400/monaspace-static-v1.400.zip
echo "2d54a586f824f32d9d2dd01ec3b990c2a4d6445efa77e20177efe382ebe51627  CozetteVector.ttf" | sha256sum -c
echo "9f113791362001d53cd4c09cbe91f9125c050ca7aab49d48393601e79b2b1d41  CozetteVectorBold.ttf" | sha256sum -c
echo "0ea1aea12f03d552a469fc017f19ea927b53bf9d21e60a41c5c476c3faf3c7f9  Monocraft.ttc" | sha256sum -c
echo "ab66d71be751495f679727332a3345597943bd4d7beebca03f5cde04bf994de7  monaspace-static-v1.400.zip" | sha256sum -c
install -D -m 644 -t ~/.local/share/fonts/CozetteVector \
    CozetteVector.ttf CozetteVectorBold.ttf LICENSE-Cozette
install -D -m 644 -t ~/.local/share/fonts/Monocraft Monocraft.ttc
unzip -q monaspace-static-v1.400.zip \
    "Static Fonts/Monaspace Neon/MonaspaceNeon-Regular.otf" \
    "Static Fonts/Monaspace Neon/MonaspaceNeon-Bold.otf" \
    "Static Fonts/Monaspace Neon/MonaspaceNeon-Italic.otf" \
    "Static Fonts/Monaspace Neon/MonaspaceNeon-BoldItalic.otf" -d neon
install -D -m 644 -t ~/.local/share/fonts/MonaspaceNeon \
    neon/MonaspaceNeon-Regular.otf neon/MonaspaceNeon-Bold.otf \
    neon/MonaspaceNeon-Italic.otf neon/MonaspaceNeon-BoldItalic.otf
fc-cache -f
#     Lisanslar: Cozette MIT (klasörde), Monocraft OFL, Monaspace OFL.

# 4) Bağla, local.kdl'yi oluştur, servisleri kaydet, temayı üret (paket ve font adımlarını atlar)
cd ~/dotfiles
./install.sh --skip-packages --skip-fonts
```

`--setopt=install_weak_deps=False` Waybar'ın önerdiği fontawesome'un kendiliğinden kurulmasını
engeller (niri'nin önerdiği alacritty artık bilerek yukarıdaki listede duruyor). mako, SwayNotificationCenter kaldırılırsa devreye giren
yedek bildirim programı (bkz. [Hızlı ayarlar ve bildirimler](#hızlı-ayarlar-ve-bildirimler)).
xdg-desktop-portal-gnome ekran paylaşımı ve ekran görüntüsü izni için, nautilus da niri'de
dosya seçme penceresi için gerekli (niri'nin portal ayarı onu kullanır). Zaten kurulu olanları
dnf atlar.

Fedora'da zaten gelenler: wireplumber, wl-clipboard, libnotify, python3, ibus, plocate.
Polkit ajanı: KDE Plasma varsa onunki kullanılır, yoksa 1b'deki mate-polkit
(`niri-polkit.service` kurulu olan ilkini seçer).

</details>

### FreeBSD

FreeBSD 15.1'e göre yazıldı (ilk hedef: ThinkPad T480, Intel UHD 620). Kurulum ve oturum
servisleri bir FreeBSD 15.1 sanal makinesinde sınandı; niri'nin kendisi gerçek bir ekran kartı
ister. Bir şey ters giderse GitHub'da issue aç.

**Paketler** hepsi resmi pkg deposundan: niri, xwayland-satellite, waybar, fuzzel, swaync,
swaylock, swayidle, swaybg, foot, alacritty, Python GTK (`py3xx-pygobject`), fontlar (JetBrains
Mono, IBM Plex Mono, Hack, Departure Mono, Monaspace), wallust, seatd, drm-kmod… Tam liste:
`install.sh` → `FREEBSD_PACKAGES`. Cozette'in vektör sürümü ve Monocraft pakette yok; kurulum
onları indirir.

**Sistem ayarları.** Kurulum bunları sorar ve root ile yapar; kendin yapmak istersen (root olarak):

```sh
sysrc seatd_enable=YES && service seatd start     # niri'nin ekrana ve klavyeye erişimi
sysrc dbus_enable=YES && service dbus start       # pil, diskler, bildirimler
sysrc kld_list+=i915kms && kldload i915kms        # Intel grafik (AMD: amdgpu)
pw groupmod video -m KULLANICI_ADIN               # seatd için
pw groupmod operator -m KULLANICI_ADIN            # masaüstünden kapat / yeniden başlat / uyku
```

Yeni gruplar bir sonraki girişte geçerli olur: kurulumdan sonra bir kez çıkış yapıp tekrar gir.

**niri'yi başlatmak.** Metin konsolunda (ttyv0) giriş yap ve:

```sh
~/.local/bin/niri-start
```

Önce sık takılınan şeylere bakar (grafik sürücüsü, seatd, `video` grubu, D-Bus); eksik varsa ne
yapacağını kopyalanabilir komutlarla yazar. Sonra niri'yi bir ConsoleKit oturumu ve kendi
D-Bus'ıyla açar (yönetici şifresi soran pencere ConsoleKit oturumu ister). niri'nin çıktısı
`~/.local/state/niri-session/niri.log` dosyasına gider; niri hatayla kapanırsa son satırları
ekrana basar. Girişte kendiliğinden açılsın istersen `~/.profile`'ın sonuna (sh):

```sh
[ "$(tty)" = /dev/ttyv0 ] && ~/.local/bin/niri-start
```

**Giriş ekranındaki (SDDM) "Niri" girişini şimdilik seçme.** niri paketi giriş ekranına bir
**Niri** girişi ekliyor, ama o niri'yi tek başına (`niri --session`) açıyor: `niri-start`'ın
yaptığı hazırlıklar ve kontroller olmadan. İlk gerçek kurulumda siyah ekranda kaldı; düzeltme
sürüyor. Seçtiysen ve ekran siyahsa: güç düğmesine kısa bas (FreeBSD düzgünce kapanır), sonra
giriş ekranının oturum menüsünden (sol alt) eski masaüstünü seç. niri'yi metin konsolundan
(`Ctrl+Alt+F2`) `niri-start` ile aç.

**Fedora'dan farkları:**

| Ne | FreeBSD'de |
|---|---|
| Servisler | systemd yok: niri açılınca `session daemon` başlatır (bkz. [Oturum nasıl başlıyor](#oturum-nasıl-başlıyor)) |
| Ses | `mixer(8)`; PulseAudio kuruluysa o. Paneldeki `VOL` ve ses tuşları ikisiyle de çalışır |
| Parlaklık | `backlight(8)`: paneldeki `LCD` ve parlaklık tuşları |
| Ağ | Paneldeki `NET` (`route` + `ifconfig`, Wi-Fi'de ağın adı). Hızlı ayarlardaki Wi-Fi ve Bluetooth düğmeleri NetworkManager ve BlueZ ister; FreeBSD'de "not available" bildirimi verir |
| Güç profili (`ECO`/`PERF`) | Yok (power-profiles-daemon yok) |
| Kapat, yeniden başlat, uyku | `shutdown -p now`, `shutdown -r now`, `acpiconf -s 3` (uykudan önce ekran kilitlenir); `operator` grubu gerekir |
| Uykuda kilit | swayidle FreeBSD'de logind'siz: başka yoldan uyuyunca (kapak, güç tuşu) kendiliğinden kilitlemez. Menüdeki **Suspend** önce kilitler; boşta kalınca kilit her zamanki gibi |
| Güncellemeler (`UPD`) | `pkg upgrade -n` ile sayar; tıklayınca terminalde `pkg upgrade` |
| Panelde `FAIL` | Yalnızca systemd'de; FreeBSD'de `~/.local/bin/session status` |
| Zamanlayıcılar | systemd-run yerine arka planda bekleyen küçük bir kabuk; panelde `TMR` aynı |

### Başka bir sistem (Other)

`./install.sh --os other` paket kurmaz: gereken programların listesini yazar (adlar dağıtıma
göre değişir). Gerisini (fontlar, bağlantılar, `local.kdl`, servisler, tema) aynen yapar.
systemd varsa servisleri systemd --user başlatır; paketi servis dosyası getirmeyen waybar, swaync
ya da mako için basit bir servis yazar (`uninstall` onu da siler). systemd yoksa FreeBSD'deki
gibi `session daemon`.

### Bu bilgisayara özel ayarlar (`local.kdl`)

`install.sh` ilk çalıştığında `~/.config/niri/local.kdl` dosyasını oluşturur (şablonu:
`examples/niri-local.kdl`). Bu dosya repoda değil: `git pull` ona hiç dokunmaz, bir daha
`install.sh` çalıştırınca da üstüne yazılmaz. Kaydettiğin an niri uygular.

| Ayar | Varsayılan (dosyada yazmıyorsa) | Ne zaman değiştirirsin |
|---|---|---|
| Laptop ekranının **ölçeği** (`scale`) | niri ekranın boyutuna ve çözünürlüğüne göre seçer | Her şey çok büyük ya da çok küçükse. Ekranın adı (`eDP-1` gibi) kurulumda bulunup yazılır. |
| **Klavye düzeni** | Sistemin düzeni (`localectl status` → X11 Layout), yani giriş ekranındakiyle aynı | niri'de başka bir düzen istersen (ör. Türkçe F) |
| **İmleç teması** | Sistemin varsayılanı (Fedora'da Adwaita) | Başka bir imleç teması kurduysan |

Harici monitörün **yeri** buraya yazılmaz, `Super+P` ile seçilir (bkz. [Ekranlar](#ekranlar)).

**Klavyeye göre değişen kısayollar.** niri kısayolu tuşun Shift'siz karakterine göre tanır.
Kısayol listesi: Almanca `Super+Shift+ß`, Türkçe Q `Super+Shift+*`, ABD `Super+Shift+/`.
Sütun genişliği `Super+-` / `Super++` (ABD'de `+` yerine `=`; Türkçe Q'da `+` ayrı bir tuş
olmadığı için genişletmek için `Super+R` ya da `Super` + sağ tıkla sürükle). Geri kalanlar harf,
rakam ve ok tuşları; her düzende aynı.

**Duvar kağıdı:** İlk kurulumda varsayılan duvar kağıdı `wallpapers/corner.jpg` seçilir ve
renkler ondan üretilir (wallust yoksa aynı fotoğraf sakura renkleriyle). Kendi resmini
`Super+S` → Appearance → **Add…** ile ekle.

### Güncellemek

```sh
cd ~/dotfiles && git pull && ./install.sh
```

Tek komut da aynısını yapar: `~/dotfiles` zaten varsa `git pull` ile günceller.

Değişiklik yapmak istersen bilgisayarına özel olanları `local.kdl`'ye yaz; ona `git pull`
dokunmaz. Repodaki dosyaları değiştirirsen `git pull` çakışabilir. O zaman GitHub'da reponun
bir kopyasını (**Fork**) alıp kendi kopyanda çalışmak daha rahat.

---

## Hangi dosya neyi kontrol ediyor

Repo'daki her üst klasör bir **stow paketidir**: içindeki yol `~` altına aynen bağlanır
(ör. `niri/.config/niri/config.kdl` → `~/.config/niri/config.kdl`).

### niri

| Dosya | Ne yapar |
|---|---|
| `niri/.config/niri/config.kdl` | Ana dosya: diğerlerini sırayla dahil eder, imleç, ekran görüntüsü yolu, ortam değişkenleri |
| `niri/.config/niri/input.kdl` | Klavye (düzen sistemden gelir), touchpad (dokunarak tıklama, yazarken kapanma), odağın fareyi takip etmesi, sürüklerken kenarda kaymama, sol üst köşe |
| `~/.config/niri/local.kdl` (repoda değil) | Bu bilgisayara özel: laptop ekranının ölçeği ve konumu, klavye düzeni, imleç teması. Şablonu `examples/niri-local.kdl`, bkz. [local.kdl](#bu-bilgisayara-özel-ayarlar-localkdl) |
| `niri/.config/niri/layout.kdl` | Boşluklar, sütun genişlikleri, odak halkası kalınlığı, gölge, yedek renkler |
| `niri/.config/niri/binds.kdl` | Bütün kısayollar |
| `niri/.config/niri/rules.kdl` | Pencere kuralları: yüzen pencerelerde yuvarlak köşe ve gölge, hangi pencereler yüzen açılır, video PiP sağ altta, ekran paylaşırken gizlenenler |
| `niri/.config/niri/animations.kdl` | Animasyonlar |

niri config'i **canlı yenilenir**: kaydettiğin an uygulanır.

### Panel, başlatıcı, bildirim, terminal

| Dosya | Ne yapar |
|---|---|
| `waybar/.config/waybar/config.jsonc` | Panel: hangi modüller nerede, biçimleri, tıklama eylemleri |
| `waybar/.config/waybar/style.css` | Panel görünümü (font, boşluk, durum renkleri) |
| `fuzzel/.config/fuzzel/fuzzel.ini` | Küçük menüler (tema seçici, onaylar) ve arama servisi çalışmıyorsa `Alt+Space` |
| `swaync/.config/swaync/config.json` | Bildirimler ve hızlı ayarlar paneli: bölümler, düğmeler, zaman aşımları |
| `swaync/.config/swaync/style.css` | Bildirimlerin ve panelin görünümü |
| `mako/.config/mako/config` | Yedek bildirim programı (yalnızca swaync kaldırılırsa çalışır) |
| `alacritty/.config/alacritty/alacritty.toml` | Ana terminal (varsayılan, GPU ile çizer): Ptyxis'teki görünüm — Hack italik 11 punt, ince yanıp sönen imleç, opak zemin (`opacity`). Renkler dosyada değil: terminal şemasından gelir (`~/.local/state/theme/alacritty.toml`'u içe aktarır; bkz. [Terminal renkleri](#terminal-renkleri)) |
| `foot/.config/foot/foot.ini` | İkinci terminal (Super+Shift+Enter): font, iç boşluk, imleç, geçmiş. Renkler (terminal şeması) ve saydamlık `theme`'in ürettiği dosyada (bkz. [Terminal renkleri](#terminal-renkleri), [Terminal saydamlığı](#terminal-saydamlığı)) |
| `swappy/.config/swappy/config` | Ekran görüntüsü düzenleyici: kayıt klasörü, kaydet/kopyala sonrası kapanma, varsayılan araç |

### Renk sistemi

| Dosya | Ne yapar |
|---|---|
| `bin/.local/bin/theme` | Renk yöneticisi (Python) |
| `themes/presets/*.toml` | Paletler. Her preset tek bir dosya. |
| `themes/terminal/*.toml` | Terminal renk şemaları (Alacritty, foot), masaüstü paletinden bağımsız. Her şema tek bir dosya. |
| `themes/templates/*` | Her bileşen için renk şablonu. **swaylock'un bütün ayarları** da burada (`swaylock.conf`), çünkü swaylock include desteklemiyor. |
| `themes/wallust/` | wallust ayarı ve ham palet şablonu (yalnızca `theme wallpaper` kullanır) |

### Servisler ve yardımcılar

| Dosya | Ne yapar |
|---|---|
| `bin/.local/bin/font` | Font yöneticisi: Settings'in Font karolarının sahibi; repodaki config'lerdeki font satırlarını yazar, seçimi `~/.local/state/font.json`'da tutar |
| `systemd/.config/systemd/user/niri-polkit.service` | Polkit (yönetici şifresi) penceresi, yalnızca niri'de: KDE'ninki, yoksa mate-polkit, xfce-polkit ya da lxpolkit |
| `systemd/.config/systemd/user/theme-apply.service` | Oturum açılışında kayıtlı temayı uygular |
| `systemd/.config/systemd/user/swaybg.service` | Duvar kağıdı |
| `systemd/.config/systemd/user/swayidle.service` | Boşta kalınca kilit ve ekran kapatma (süre: Settings → Screen lock) |
| `systemd/.config/systemd/user/device-notify.service`, `bin/.local/bin/device-notify` | Pil azalınca ve USB disk takılınca bildirim (bkz. [Hızlı ayarlar ve bildirimler](#hızlı-ayarlar-ve-bildirimler)) |
| `systemd/.config/systemd/user/swaync.service.d/niri-only.conf` | swaync'in KDE/GNOME'da başlamasını engeller |
| `systemd/.config/systemd/user/niri.service.d/xdg-config-dirs.conf`, `niri/.config/niri/xdg/kdeglobals` | niri'den açılan KDE uygulamaları (Dolphin) terminal olarak Ayarlar → Default apps → Terminal'deki seçimi açar. Yalnızca niri.service'e uygulanır, KDE oturumu görmez. systemd'li sistemlerde (Fedora); FreeBSD'de Dolphin kendi ayarındaki terminali açar |
| `systemd/.config/systemd/user/mako.service.d/niri-only.conf` | mako'yu yalnızca niri'de ve yalnızca swaync kurulu değilse başlatır |
| `systemd/.config/systemd/user/app-…@autostart.service.d/not-in-niri.conf` | KDE'den gelen bazı autostart programlarının niri'de **başlamaması** (bkz. [Notlar](#notlar)) |
| `autostart/.config/autostart/nm-applet.desktop` | Wi-Fi tepsi simgesi, yalnızca niri'de |
| `autostart/.config/autostart/blueman.desktop` | Bluetooth tepsi simgesi, yalnızca niri'de |
| `bin/.local/bin/osd` | Ses/mikrofon/parlaklık tuşları: değeri değiştirir, üst ortada gösterge açar |
| `bin/.local/bin/lock-screen` | Ekranı kilitler (zaten kilitliyse bir şey yapmaz) |
| `bin/.local/bin/layout-mode` | Otomatik ızgara düzeni (AUTO) ve elle düzen (FREE), bkz. [Otomatik düzen](#otomatik-düzen-auto--free) |
| `bin/.local/bin/calendar-popup` | Saate tıklayınca açılan takvim (GTK3 + gtk-layer-shell) |
| `bin/.local/bin/media-popup` | Medya başlığına tıklayınca açılan küçük kontrol kutusu (GTK3 + gtk-layer-shell) |
| `bin/.local/bin/quick-settings` | Hızlı ayarlar panelindeki düğmelerin komutları (Wi-Fi, Bluetooth, güç profili, oturum…) |
| `bin/.local/bin/bar-status` | Waybar'ın gerektiğinde görünen göstergeleri: MIC/CAM/SCR, MIC off, FAIL, CPU/MEM/TEMP, VPN, ECO/PERF |
| `bin/.local/bin/awake` | Ekranı açık tutar (kafein): boşta kilit ve ekran kapatma durur |
| `bin/.local/bin/night-light` | Gece ışığını açar/kapatır (`night-light.service`) |
| `bin/.local/bin/screenshot-edit` | Alan seçtirip görüntüyü swappy'de açar (ya da son görüntüyü, ya da verilen dosyayı) |
| `bin/.local/bin/screenshot`, `systemd/.config/systemd/user/screenshot-watch.service` | Ekran görüntüsü bildirimi (**Save** · **Edit**), son 10 görüntüyü RAM'de tutar; `screenshot save` son görüntüyü kaydeder, bkz. [Ekran görüntüsü](#ekran-görüntüsü) |
| `bin/.local/bin/screen-record` | Ekran kaydı (wf-recorder): başlat/durdur, Waybar'daki `REC` |
| `bin/.local/bin/launcher` | Arama penceresi (`Alt+Space`), bkz. [Arama](#arama-altspace) |
| `systemd/.config/systemd/user/launcher.service` | Arama penceresini arka planda hazır tutar |
| `bin/.local/bin/updates` | Panelde `UPD` sayısı ve "Update system" (terminalde dnf + Flatpak) |
| `bin/.local/bin/terminal` | Varsayılan terminali açar (`Super+Enter`; `terminal -- komut` komutu içinde çalıştırır). Seçim Ayarlar → Default apps → Terminal |
| `bin/.local/bin/timer-status` | Panelde `TMR` geri sayımı (aramadan kurulan zamanlayıcılar) |
| `bin/.local/bin/clipboard` | Pano geçmişini tutar (`store`, `list`, `clear`), bkz. [Pano geçmişi](#pano-geçmişi-superctrlv) |
| `systemd/.config/systemd/user/clipboard-history.service` | Her kopyalamada `clipboard store`'u çalıştırır (`wl-paste --watch`) |
| `bin/.local/bin/settings` | Ayarlar penceresi (`Super+S`), bkz. [Ayarlar uygulaması](#ayarlar-uygulaması) |
| `bin/.local/share/applications/dotfiles.settings.desktop` | Ayarlar penceresinin başlatıcıdaki kaydı (KDE menüsünde gizli) |
| `bin/.local/bin/shortcuts` | Bütün kısayollar penceresi: `binds.kdl`'yi (ve Ayarlar → Shortcuts'taki değişiklikleri) okur, aranabilir; `shortcuts list` terminalde, `shortcuts reset` değişiklikleri geri alır. Ayarlar uygulaması kısayol sayfası için bunu modül olarak kullanır. |
| `bin/.local/share/applications/dotfiles.shortcuts.desktop` | Kısayollar penceresinin aramadaki kaydı ("Shortcuts", Türkçe anahtar kelimelerle; KDE menüsünde gizli) |
| `bin/.local/bin/displays` | Harici monitörün laptopa göre yeri (üst/alt/sol/sağ), her monitör için ayrı hatırlanır, bkz. [Ekranlar](#ekranlar) |
| `systemd/.config/systemd/user/displays-watch.service` | Monitör takılınca Waybar'ı ve dock'u yeniden başlatır (`displays watch`; Waybar 0.14 yeni ekranda barı bazen çizmiyor), bkz. [Ekranlar](#ekranlar) |
| `bin/.local/bin/dock`, `systemd/.config/systemd/user/dock.service` | Gerekince görünen dock, bkz. [Dock](#dock) |
| `systemd/.config/systemd/user/night-light.service` | Gece ışığı: wlsunset ile sıcak ekran rengi. Oturum açılışında kendiliğinden başlamaz. |
| `systemd/.config/systemd/user/night-light-auto.timer`, `night-light-auto.service` | Otomatik gece ışığı: 19:00'da açar, 07:00'de kapatır, oturum açılışında saate göre ayarlar. Otomatik kapalıyken hiçbir şey yapmaz. |
| `systemd/.config/systemd/user/layout-mode.service` | `layout-mode`'u niri oturumunda arka planda çalıştırır |
| `flatpak/brave-flags.conf` | Brave'in niri'de de KWallet kullanması (bkz. [Notlar](#notlar)). Yalnızca KWallet kullanılıyorsa kopyalanır. |
| `wallpapers/` | Duvar kağıtların. Varsayılan `corner.jpg` dışında içindekiler git'e girmez (bkz. [Duvar kağıdı](#duvar-kağıdı)). |
| `get.sh` | Tek komutla kurulum: git'i (yoksa) kurar, repoyu `~/dotfiles`'a indirir ya da günceller, `install.sh`'yi başlatır |
| `install.sh` | Etkileşimli kurulum (Fedora / FreeBSD / Other): paketler, fontlar, FreeBSD sistem ayarları, bağlantılar, `local.kdl`, servisler, tema. POSIX sh (FreeBSD'de bash gerekmez). `uninstall` ile geri alır. Bkz. [Kurulum](#kurulum-sıfırdan) |
| `bin/.local/bin/session` | Oturum servisleri: systemd yoksa (FreeBSD) niri'nin başlattığı küçük servis yöneticisi (`session daemon`); `session status`, `start`/`stop`/`restart`/`is-active`/`log <servis>` systemd'de de çalışır (ona iletir). Kilit, uyku, kapat, yeniden başlat da buradan |
| `bin/.local/bin/niri-start` | niri'yi metin konsolundan başlatır; önce grafik sürücüsü, seatd, gruplar ve D-Bus'a bakar (bkz. [FreeBSD](#freebsd)) |
| `examples/niri-local.kdl` | `~/.config/niri/local.kdl`'nin şablonu (install.sh yalnızca dosya yoksa kullanır) |
| `check.sh` | Bütün config'leri programları çalıştırmadan doğrular (Fedora ve FreeBSD; olmayan aracın kontrolünü atlar) |
| `LICENSE` | MIT lisansı |

### Repo dışında kalanlar (üretilen ya da kopyalanan)

| Yol | Nedir |
|---|---|
| `~/.config/niri/local.kdl` | Bu bilgisayara özel niri ayarları; `install.sh` bir kez oluşturur, sonra senin |
| `~/.local/state/dotfiles-backup/` | `install.sh --backup`'ın taşıdığı eski dosyalar (tarihli klasörler) |
| `~/.local/state/theme/` | `theme` komutunun ürettiği renk dosyaları (Alacritty'nin içe aktardığı `alacritty.toml` dahil), kayıtlı seçim (tema ve terminal şeması), duvar kağıdı bağlantısı |
| `~/.local/state/dock/` | Dock'un sabitleri ve önerilmeyenleri (`state.json`), uygulama kullanım puanları (`usage.json`) |
| `~/.local/state/displays/` | `displays` komutunun hatırladığı monitör yerleri (`state.json`) ve niri'nin okuduğu `niri.kdl` |
| `~/.local/state/settings/` | Ayarlar uygulamasının yazdıkları: touchpad ve klavye (`niri.kdl`), değiştirilen kısayollar (`shortcuts.json` → `binds.kdl`), kilit süresi ve gece ışığı (`services.env`), terminal saydamlığı ve diğer değerler (`settings.json`). Hızlı ayarlar → Window gaps açıkken `gaps.kdl` |
| `~/.cache/settings/` | Duvar kağıtlarının küçük resimleri (silinebilir, yeniden üretilir) |
| `~/.config/niri-mimeapps.list` | Ayarlar → Default apps'in yazdığı, yalnızca niri oturumunun okuduğu varsayılan uygulamalar |
| `~/.config/niri-xdg-terminals.list` | Ayarlar → Default apps → Terminal'in yazdığı varsayılan terminal (`terminal` okur) |
| `~/.local/state/launcher/` | Arama penceresinin hatırladığı sık kullanılan uygulamalar, emojiler ve `>` komutları |
| `$XDG_RUNTIME_DIR/clipboard/` | Pano geçmişi, resimler `images/` altında (RAM'de, oturum kapanınca silinir) |
| `$XDG_RUNTIME_DIR/screenshots/` | Son 10 ekran görüntüsü (RAM'de); kaydedilenler `~/Pictures/Screenshots/` |
| `~/.config/systemd/user/niri.service.wants/` | `install.sh`'nin oluşturduğu servis bağlantıları (systemd'li sistemlerde) |
| `~/.local/state/niri-session/` | systemd'siz oturumda (FreeBSD) servislerin günlükleri ve `niri-start`'ın niri günlüğü |
| `~/.local/share/fonts/DepartureMono/` `CozetteVector/`, `Monocraft/`, `MonaspaceNeon/` | Fontlar (adım 3 ve 3b) |
| `~/.local/state/font.json` | Font seçimi; `font` komutu yazar |
| `~/.cargo/bin/wallust` | wallust (Fedora; FreeBSD'de paket) |
| `~/.var/app/com.brave.Browser/config/brave-flags.conf` | Brave flags'in kopyası (Flatpak sandbox'ı symlink'i göremez) |

---

## Oturum nasıl başlıyor

```
GDM → niri-session → niri.service
        ├─ niri.service.wants/ (install.sh kaydeder)
        │    niri-polkit · theme-apply → waybar · swaync · swaybg · swayidle · layout-mode
        │    (swaync kurulu değilse onun yerine mako)
        └─ XDG autostart (OnlyShowIn=niri olanlar + KDE'de de açılanlar)
             nm-applet · blueman · KDE Connect · …
             (Cisco Secure Client, Xwayland Video Bridge, imsettings/IBus niri'de başlamaz)
```

Bu servislerin hiçbiri KDE oturumunda başlamaz. Durumlarını görmek için:

```bash
systemctl --user status niri-polkit theme-apply waybar swaync swaybg swayidle layout-mode
```

**systemd olmayan sistemde (FreeBSD)** aynı servisleri niri'nin kendisi başlatır:

```
niri-start → ck-launch-session → dbus-run-session → niri --session
        └─ config.kdl: spawn-sh-at-startup "session daemon"
             tema → niri-polkit · waybar · swaync · swaybg · swayidle · layout-mode
                    · launcher · clipboard-history · screenshot-watch · device-notify
                    · displays-watch · dock (+ gece ışığı, açıksa)
             XDG autostart (niri msg action spawn-sh ile)
```

`session daemon` çöken servisi 1 saniye sonra yeniden başlatır (10 saniyede 5 kez çökerse
bırakır ve `failed` gösterir), 07:00 ve 19:00'da otomatik tema ve gece ışığı işlerini yapar,
niri kapanınca hepsini kapatır. systemd'nin niri.service'i çalışıyorsa (Fedora) ya da niri
pencere içinde çalışıyorsa hiçbir şey yapmaz. Komutlar her iki sistemde de aynı:

```sh
~/.local/bin/session status            # servisler ve durumları
~/.local/bin/session restart waybar    # yeniden başlat (start, stop, is-active da var)
~/.local/bin/session log waybar        # günlük (FreeBSD: ~/.local/state/niri-session/waybar.log)
```

---

## Renkler: `theme` komutu

```bash
theme preset sakura                 # sabit palet
theme wallpaper sakura-gece.jpg     # duvar kağıdını değiştir + renkleri ondan üret
theme wallpaper foto.png --light    # açık tema zorla (ya da --dark)
theme wallpaper foto.png --keep-colors   # yalnızca duvar kağıdı, renkler aynı
theme wallpaper none                # duvar kağıdını kaldır (düz renk)
theme auto on                       # duvar kağıdı renkleri gündüz açık, akşam koyu (off: kapat)
theme list                          # presetler (* = geçerli)
theme pick                          # menüden seç: preset ya da duvar kağıdı (fuzzel) — Super+Shift+T
theme current                       # geçerli seçim
theme apply                         # kayıtlı seçimi yeniden uygula
theme terminal                      # terminal şemaları (* = geçerli)
theme terminal gruvbox-light        # terminal renkleri (Alacritty, foot); desktop = temanın renkleri
theme terminal toggle               # terminal: açık ↔ koyu ikiz (ya da doğrudan light / dark)
```

Gelen presetler: **sakura** (varsayılan), kanagawa, rose-pine, rose-pine-dawn, catppuccin-mocha,
catppuccin-latte, gruvbox, tokyo-night, nord, everforest.

**Seçim kalıcıdır** (`~/.local/state/theme/state.json`). Her oturum açılışında yeniden uygulanır.

**Otomatik açık/koyu (Auto):** renkler duvar kağıdından geliyorsa Settings → Appearance →
Wallpaper colors → **Auto** (ya da `theme auto on`). 07:00'de açık, 19:00'da koyu renklere
geçer (`theme-auto.timer`); bilgisayar uykudaysa uyanınca, kapalıysa oturum açılışında yetişir.
Elle **Light** ya da **Dark** seçmek otomatiği kapatır. Presetlerde etkisi yok (onların tek bir
hali var). Saatler: `bin/.local/bin/theme` → `DAY_START` / `NIGHT_START` ve timer dosyası.

### Ne anında güncellenir?

| Bileşen | Nasıl |
|---|---|
| niri (odak halkası, arka plan, overview) | Dahil ettiği dosyayı kendisi izler, anında |
| Waybar | `@import` ettiği renk dosyasını kendisi izler (`reload_style_on_change`), anında |
| swaync (bildirimler, panel) | `swaync-client --reload-css`, anında |
| mako (yedek) | `makoctl reload`, anında |
| Açık foot pencereleri | Kaçış dizileriyle, anında |
| Açık Alacritty pencereleri | İçe aktardığı renk dosyasını kendisi izler, anında (yalnızca terminal şeması değişince; bkz. [Terminal renkleri](#terminal-renkleri)) |
| Yeni foot pencereleri | include ettiği dosyadan |
| fuzzel, swaylock | Her açılışta dosyayı okur |
| swaybg | Yalnızca görsel ya da renk değiştiyse yeniden başlar |

### Renk anahtarları

Bütün şablonlar ve presetler aynı adları kullanır:

| Anahtar | Kullanıldığı yer |
|---|---|
| `bg` | Ana arka plan (panel, bildirim, başlatıcı, kilit ekranı; terminal şeması Desktop colors iken terminal) |
| `surface` | Bir ton farklı yüzey (overview arka planı) |
| `overlay` | Seçim, hover, pasif odak halkası |
| `muted` | Soluk yazı, boş workspace |
| `subtle` | İkincil yazı (pencere başlığı) |
| `fg` | Ana yazı |
| `accent` | Vurgu: odak halkası, seçili workspace, imleç, kenarlıklar |
| `accent2` | İkinci vurgu: ses/parlaklık göstergesi, linkler, kilit ekranı doğrulama |
| `urgent` | Hata, acil bildirim, kritik pil |
| `warn` | Uyarı, düşük pil, Caps Lock |
| `ok` | Şarjda |
| `color0` … `color15` | Terminalin 16 rengi (terminal şeması Desktop colors iken; bkz. [Terminal renkleri](#terminal-renkleri)) |

### Duvar kağıdından renk üretimi nasıl çalışır?

`theme wallpaper` wallust'ı `lchansi` + `ansidark16` ile çalıştırır. Bu ayar terminal renklerinde
ANSI sırasını korur (1 kırmızı, 2 yeşil, 3 sarı, 4 mavi, 5 macenta, 6 camgöbeği), yani hata
çıktıları yine kırmızı görünür. Tonlar görselden gelir, açıklık ve doygunluk sakin bir pastel
aralığa çekilir. Vurgu rengi her zaman macenta yuvasından gelir, böylece her görselde sakura
pembesine yakın kalır.

Açık ya da koyu tema, görselin ortalama parlaklığına göre seçilir. `--light` ya da `--dark`
ile zorlayabilirsin.

---

## Yeni preset eklemek

Yeni bir preset **tek bir dosya** demek:

```bash
cp ~/dotfiles/themes/presets/sakura.toml ~/dotfiles/themes/presets/benim.toml
# benim.toml'u düzenle: name, variant ve renkler
theme preset benim
```

Dosya biçimi:

```toml
name = "Benim Temam"
variant = "dark"          # ya da "light"

[ui]                      # ZORUNLU: 11 renk, #rrggbb
bg      = "#1d1a21"
surface = "#26222b"
overlay = "#332d39"
muted   = "#6f6577"
subtle  = "#a397a8"
fg      = "#ede4ea"
accent  = "#f4a7b9"
accent2 = "#c9a7e0"
urgent  = "#e8697d"
warn    = "#e9c28b"
ok      = "#a8c9a0"

[term]                    # İSTEĞE BAĞLI: yazmadığın terminal renkleri [ui]'dan türetilir
color0 = "#2b2630"
# … color15'e kadar
```

Eksik ya da hatalı bir renk varsa `theme` hangi anahtar olduğunu söyler. Sonra
`~/dotfiles/check.sh` yeni preseti her bileşen için doğrular.

**Yeni bir bileşeni renk sistemine bağlamak:** `themes/templates/` içine bir dosya koy.
İçinde `{{bg}}` → `#1d1a21` ve `{{bg.hex}}` → `1d1a21` biçimleri kullanılabilir. `theme`, dosyayı
aynı adla `~/.local/state/theme/` altına üretir. Programın config'inden o dosyayı include et.

---

## Duvar kağıdı

1. Görselleri `~/dotfiles/wallpapers/` içine koy. Klasör yoksa: `mkdir -p ~/dotfiles/wallpapers`
2. `theme wallpaper <dosya-adı>` komutunu çalıştır. Sadece dosya adı yazarsan bu klasörde aranır; tam yol da verebilirsin.

| İstek | Komut |
|---|---|
| Renkleri görselden üret | `theme wallpaper x.jpg` |
| Görseli değiştir, renkler kalsın | `theme wallpaper x.jpg --keep-colors` |
| Görseli kaldır (temanın düz arka plan rengi) | `theme wallpaper none` |
| Preset'e geç (görsel kalır) | `theme preset rose-pine` |

**Varsayılan duvar kağıdı** `corner.jpg`: repo sahibinin (ArdaFA) kendi çektiği fotoğraf,
repo'nun geri kalanıyla aynı lisansla ([MIT](LICENSE)). Repo'daki kopya 3840×2880'e küçültüldü,
kamera ve konum bilgileri (EXIF) silindi.

**Eklediğin görseller git'e girmez.** `.gitignore` bu klasörde yalnızca `corner.jpg`'yi ve boş
`.gitkeep` dosyasını izler; yeni bir klonda klasörde yalnızca varsayılan duvar kağıdı gelir. Bu
yüzden kendi görsellerin dotfiles'la birlikte yedeklenmez: başka bir bilgisayara geçerken `wallpapers/` klasörünü ayrıca kopyala. Kayıtlı tema
görselin tam yolunu tutar. Görsel silinir ya da taşınırsa bir sonraki girişte arka plan düz renge
döner; ondan üretilmiş renkler kalır.

---

## Otomatik düzen: AUTO / FREE

niri pencereleri sağa doğru uzayan bir şeride dizer; sığmayanlar ekranın dışında bekler. Bunun
yerine ekranı dolduran sabit bir ızgara istediğin için `layout-mode` adlı küçük bir servis var:
niri'nin olaylarını dinler, pencereleri niri'nin IPC komutlarıyla doğru sütuna taşır ve
genişliklerini ayarlar. niri bunu kendisi yapmıyor, yani bu bizim eklentimiz.

İki mod var. Paneldeki küçük etiket hangisinde olduğunu gösterir. **`Super+T`**, etikete
tıklamak ya da hızlı ayarlar panelindeki **Auto layout** düğmesi modu değiştirir. Her girişte
AUTO ile başlar.

**AUTO (varsayılan):** her workspace'teki döşeli pencereler en fazla iki sütuna dizilir.

| Pencere sayısı | Düzen |
|---|---|
| 1 | Tam ekran |
| 2 | Yan yana, %50 / %50 |
| 3 | Solda bir pencere tam yükseklikte, sağda iki pencere alt alta |
| 4 | 2×2: ekran bir dikey ve bir yatay çizgiyle dört eşit parçaya bölünür |
| 5 ve fazlası | İki sütuna dengeli: 5'te solda 3 sağda 2, 6'da 3/3, 7'de 4/3… |

- Sütunlar eşit genişlikte, bir sütundaki pencereler eşit yükseklikte.
- **Sıra** okuma sırasıdır: önce sol sütun yukarıdan aşağı, sonra sağ sütun. Yeni açılan pencere
  sona, yani sağ alta eklenir. Başka workspace'ten gelen ya da `Super+V` ile döşeliye dönen
  pencere de öyle.
- Bir pencere kapanınca, başka workspace'e gidince ya da yüzen olunca düzen kalanlarla yeniden
  kurulur.
- **Yer değiştirmek:**
  - `Super+Ctrl+←/→` (ya da `H`/`L`): odaktaki pencere, yandaki sütunda aynı satırdaki pencereyle
    yer değiştirir. O yönde sütun yoksa pencere yandaki monitöre gider.
  - `Super+Ctrl+↑/↓` (ya da `K`/`J`): sütun içinde üstteki ya da alttakiyle yer değiştirir.
  - Fareyle: `Super` + sol tıkla pencereyi başka bir yere bırak. Düzen, bıraktığın yere göre
    yeniden kurulur.
- **Boyutlandırmak:**
  - Sütun genişliğini değiştirince (`Super` + sağ tık, `Super+R`, `Super+-` / `Super++`) diğer
    sütun kalan alana sığar. Diğer sütun en az 200 px kalır; daha fazla büyütürsen sütun geri
    çekilir.
  - Pencere yüksekliğini değiştirince (`Super+Shift+-` / `Super+Shift++`, sağ tıkla dikey sürükle)
    aynı sütundakileri niri kendisi sığdırır.
  - Elle verdiğin boyutlar, düzen yeniden kurulana kadar kalır: pencere açılıp kapanınca ya da
    yer değiştirince her şey yine eşitlenir.
- `Super+F` (sütunu büyüt) ve `Super+Shift+F` (tam ekran) bilerek taşırır; servis bunlara
  karışmaz.
- Sütuna katma/çıkarma (`Super+,` / `Super+.`) ve sütunu başa/sona taşıma
  (`Super+Ctrl+Home/End`) ızgarayı bozar; servis hemen okuma sırasına göre yeniden kurar. Bunlar
  FREE'de işe yarar.

**FREE:** servis düzenlemeyi bırakır; pencereler döşeli kalır, hiçbiri yüzen olmaz.

- Hiçbir şey yerinden oynamaz. Boyutu ve sırayı klavyeyle ya da `Super` + sağ tık / sol tık ile
  elle ayarlarsın.
- niri'nin olağan davranışı geçerlidir: yeni pencere odaktakinin sağına açılır, sığmayanlar
  ekranın dışında bekler.
- `Super+Ctrl+←/→` FREE'de sütunu taşır (niri'nin varsayılanı).
- Tek bir pencereyi yüzdürmek için `Super+V` (iki modda da).
- AUTO'ya dönünce ızgara mevcut okuma sırasıyla yeniden kurulur; elle verdiğin boyutlar sıfırlanır.

**Bilinen sınırlar:**

- **Yeniden kurma:** niri'de "şu pencereyi şu sütunun şu satırına koy" diye bir komut yok.
  - Servis pencereleri "sütuna kat / sütundan çıkar" komutlarıyla adım adım taşır. En kısa adım
    sırasını kendisi hesaplar ve hepsini tek seferde gönderir.
  - Yeni pencere bir an niri'nin koyduğu yerde görünür, ~0,15 sn sonra kısa bir animasyonla
    yerine kayar.
- **Çok pencere:** 7–8 pencerede satırlar epey alçalır. Belli bir yüksekliğin altına inmeyen
  uygulamalar sütuna sığmayabilir.
- **En küçük genişlik:** Bazı uygulamalar (ör. Brave) belli bir genişliğin altına inmez. O sütun
  o kadar geniş kalır, diğeri kalan alanı alır. İkisi de sığmıyorsa taşma önlenemez.
- **Görünüm hizalaması:** niri'de görünümü doğrudan ayarlayan bir komut yok. Genişlikler
  değişince görünüm kaymış kalabiliyor (solda boşluk, sağda kesik pencere). Servis bunu,
  bir anlığına ilk ve son pencereye odaklanıp sana geri dönerek düzeltir.
  - Alt+Tab listesi bundan etkilenmez, çünkü 750 ms bekleyerek ekliyor.
  - Bu birkaç milisaniyede bastığın bir tuş başka pencereye gidebilir.
  - Fareyle boyutlandırdıktan sonra hizalama, fare 1 sn durunca yapılır. Sürüklerken 1 sn'den
    uzun beklersen sürükleme biter; tekrar tutman gerekir.
- **Gizli workspace'ler:** Görünmeyen bir workspace'te düzen hemen kurulur ve odak değişmez.
  Görünüm hizalaması o workspace'e geçince yapılır.

**Komutlar:**

```bash
layout-mode toggle            # AUTO ↔ FREE (Super+T ile aynı)
layout-mode auto | free       # belirli moda geç
layout-mode status            # auto / free / off (servis çalışmıyorsa)
layout-mode move left|right   # AUTO: yandakiyle yer değiştir, FREE: sütunu taşı (Super+Ctrl+←/→)
systemctl --user status layout-mode     # servis durumu ve hataları
systemctl --user stop layout-mode       # bu oturum için kapat (pencereler olduğu gibi kalır)
```

- **Tamamen kapatmak:**
  - `install.sh` içindeki `NIRI_SERVICES` listesinden `layout-mode.service`'i sil.
  - `systemctl --user remove-wants niri.service layout-mode.service` çalıştır.
  - Waybar'dan etiketi kaldırmak için `config.jsonc`'deki `"custom/layout"` girdisini sil.
  - Servis kapalıyken `Super+Ctrl+←/→` niri'nin olağan sütun taşımasını yapar.
- **Ayrıntılı günlük:** `systemctl --user edit layout-mode` → `[Service]` altına
  `Environment=LAYOUT_MODE_DEBUG=1`, sonra `systemctl --user restart layout-mode` ve
  `journalctl --user -u layout-mode -f`.
- **Ayarlar:**
  - Bekleme süreleri ve en küçük sütun genişliği (200 px) scriptin başındaki sabitlerde.
  - Pencerelerin sütunlara dağılımı `grid()` fonksiyonunda (ör. 3 pencerede soldaki tek pencere).
  - niri'deki `gaps` değerini kendisi okur: Window gaps açıksa `~/.local/state/settings/gaps.kdl`'den,
    değilse `layout.kdl`'den.
  - `./check.sh` planlayıcıyı rastgele düzenlerle dener (`layout planner`).

---

## Kısayollar

Değiştirmek için: **`Super+S` → Shortcuts** (bkz. [aşağıda](#kısayolları-değiştirmek-ayarlar--shortcuts)) ya da
elle `niri/.config/niri/binds.kdl`. İkisi de kaydettiğin an geçerli olur.

- **Mod** = Super (Windows tuşu). KDE içinde pencere olarak açıkken Mod = Alt.
- Kalıp: **Ctrl** = taşı, **Shift** = monitör ya da dikey, **Shift+Ctrl** = monitöre taşı.
- Almanca klavyede AltGr isteyen `[ ] / =` tuşları bilerek kullanılmadı.
- **Bütün kısayollar, aranabilir:** `Alt+Space` → `shortcuts` (ya da `kısayollar`, `tuşlar`). Arama
  kutusuna `workspace`, `masaüstü taşı`, `screenshot` gibi yaz. Liste `binds.kdl`'den okunur: yeni
  bir kısayol eklersen kendiliğinden görünür (açıklaması yoksa eylemin adı yazılır). Terminalde:
  `shortcuts list`. niri'nin kendi bildiği `Alt+Tab` ve `Super` + sürükle de listede.
- Ekranda kısa liste: `Super+?` (Almanca `Super+Shift+ß`, Türkçe Q `Super+Shift+*`, ABD `Super+Shift+/`). Listedeki açıklamalar İngilizce; `binds.kdl`'de
  `hotkey-overlay-title="…"` ile yazılıyor.

### Kısayolları değiştirmek (Ayarlar → Shortcuts)

`Super+S` → **Shortcuts** bütün kısayolları bölüm bölüm gösterir; üstteki kutuya yazarak ara
(`workspace`, `pano`, `screenshot` …).

- **Değiştirmek:** satırdaki tuşa tıkla, açılan kutu yeni tuşları bekler; bas (ör. `Super+B`).
  Kutu açıkken niri kısayolları bırakır, yani `Super+Q` gibi tuşlar pencereyi kapatmaz, kaydedilir.
  `Esc` vazgeçer, `Backspace` o kısayolu tuşsuz bırakır (*Not set*; tıklayıp yeniden verebilirsin).
- **Çakışma:** basılan tuş başka bir kısayolunsa sorar: **Replace** dersen tuş bu kısayola geçer,
  ötekinin tuşu kalmaz (*Not set*). `Alt+Tab` gibi niri'nin kendi tuşları verilmez.
- **Değişen tuşlar** vurgu renginde görünür; yanındaki **Reset** varsayılana döndürür. En altta
  **Reset all** hepsini geri alır (kendi kısayolların kalır).
- **Fare tuşları:** kutu açıkken farenin **orta**, **geri** ya da **ileri** tuşuna bas (istersen
  `Super`/`Ctrl`/`Alt` ile). niri yalnızca bu üçüne (ve sol/sağ tıka) kısayol verebilir; başka bir
  fare tuşuna basınca kutu numarasını söyler ("Mouse button 12"). Tuşu hiç tepki vermiyorsa (ör. DPI
  tuşu) fare onu kendi içinde kullanıyordur; klavye tuşu gönderen fare tuşları normal tuş gibi
  yakalanır. Sınırlar: tek başına orta tık olmaz (yapıştırma, yeni sekmede açma),
  `Super`+orta tık niri'de görünümü sürükler; tek başına geri/ileri olur ama önce sorar, çünkü
  tarayıcı ve dosya yöneticisi o tuşu geri/ileri için kullanır. Hangi tuşu ne gönderiyor merak
  edersen: **Add shortcut** → **Press to set** → bas, sonra **Cancel**.
- **Super+1–9 gibi satırlar** tek seferde değişir: değiştiricilerle birlikte herhangi bir rakama
  bas (ör. `Alt+3` → bütün workspace'ler `Alt+1…9`).
- **Kendi kısayolun:** **Add shortcut** → bir ad, bir komut (ya da **Choose an app**: uygulamayı
  `gtk-launch` ile açar) ve tuşlar. **Your shortcuts** bölümünde görünür; **Edit** / **Delete**.
  Komut `sh -c` ile çalışır, `~` ve `&&` kullanılabilir. (`~/.local/bin` niri'nin PATH'inde yok:
  kendi betiklerin için tam yol yaz, ör. `~/.local/bin/clipboard clear`.)
- Tek başına harf ya da `Enter` gibi tuşlar verilmez (uygulamalarda çalışmaz olurdu): `Super`, `Ctrl`
  ya da `Alt` ekle. `F1`–`F12`, `Print` ve medya tuşları tek başına olur.
- **Nereye yazılır:** `~/.local/state/settings/shortcuts.json` (kayıt) ve ondan üretilen
  `~/.local/state/settings/binds.kdl`. `config.kdl` onu repodaki `binds.kdl`'den sonra okur; niri'de
  aynı tuş sonraki dosyada geçerli olur. Repodaki `binds.kdl` hiç değişmez, `git pull` ile gelen
  yeni kısayollar da gelir. niri'de bir kısayolu silmek yok: boşa çıkan tuş, hiçbir şey yapmayan
  `spawn "true"`'ya bağlanır. Dosya yazılmadan önce `niri validate` ile denetlenir.
- **Geri almak (terminalden):** `shortcuts reset`: bütün değişiklikler ve kendi kısayolların
  gider, kayıt `shortcuts.json.bak` olarak saklanır.
- `Super+?` listesi ve `shortcuts` penceresi değişen tuşları gösterir.

### Genel

| Kısayol | İş |
|---|---|
| `Super+Enter` | Terminal (alacritty): Ptyxis'in görünümü, GPU ile çizim |
| `Super+Shift+Enter` | Terminal (foot): yarı saydam, niri bulanıklığı |
| `Alt+Space` / `Super+Space` | Arama: uygulama, pencere, dosya, ayar, hesap makinesi, emoji (bkz. [Arama](#arama-altspace)) |
| `Super+Ctrl+V` | Pano geçmişi (bkz. [Pano geçmişi](#pano-geçmişi-superctrlv)) |
| `Super+S` | Ayarlar penceresi (bkz. [Ayarlar uygulaması](#ayarlar-uygulaması)) |
| `Super+Shift+T` | Renk teması seç: presetler ve `wallpapers/` içindeki resimler (resim seçilirse renkler ondan üretilir). Yazarak ara, ör. `light` ya da `wallpaper`. |
| `Alt+Tab` / `Alt+Shift+Tab` | Son kullanılan pencereler arasında geçiş (niri). Seçili pencerenin vurgusu temanın rengini alır. `` Alt+` `` aynı uygulamanın pencereleri. |
| `Super+Q` | Pencereyi kapat |
| `Super+Ctrl+Q` | Donmuş uygulamayı zorla kapat: önce sorar, sonra programı bitirir (bütün pencereleriyle). X11 uygulamalarında çalışmaz. |
| `Super+O` | Genel bakış (overview). Sol üst köşeye fareyle gitmek de açar. |
| `Super+?` | Kısayol listesi (Almanca `Super+Shift+ß`, Türkçe Q `Super+Shift+*`, ABD `Super+Shift+/`) |
| `Super+Alt+L` | Ekranı kilitle |
| `Super+Shift+P` | Ekranları kapat (fare/klavye ile açılır) |
| `Super+P` | Harici monitör laptopun neresinde: üstte, altta, solda, sağda (bkz. [Ekranlar](#ekranlar)) |
| `Super+Shift+E` | Oturumu kapat (onay ister) |
| `Super+Escape` | Bir uygulama (ör. sanal makine) kısayolları yakaladıysa geri al |
| `Super+T` | Düzen modu: AUTO (ızgara) ↔ FREE (elle), bkz. [Otomatik düzen](#otomatik-düzen-auto--free) |

### Odak ve taşıma

| Kısayol | İş |
|---|---|
| `Super+←/→` veya `Super+H/L` | Sol/sağ sütuna odaklan. Kenardaysa yandaki monitöre geçer. |
| `Super+↑/↓` veya `Super+K/J` | Sütun içinde üst/alt pencere |
| `Super+Home` / `Super+End` | İlk / son sütun |
| `Super+Ctrl+←/→` veya `Super+Ctrl+H/L` | AUTO: odaktaki pencereyi yandaki sütundaki komşusuyla yer değiştir. FREE: sütunu sola/sağa taşı. Kenardaysa yandaki monitöre. |
| `Super+Ctrl+↑/↓` veya `Super+Ctrl+K/J` | Pencereyi sütun içinde üstteki/alttaki ile yer değiştir |
| `Super+Ctrl+Home` / `Super+Ctrl+End` | Sütunu en başa / sona taşı |

### Fare

Ayarı: `niri/.config/niri/input.kdl`.

| Hareket | İş |
|---|---|
| Fareyi bir pencerenin üstüne getir | O pencere odaklanır, ama yalnızca tamamen görünüyorsa. Kısmen görünen bir pencere odak almaz ve görünüm kaymaz. |
| Pencereye tıkla | Odaklanır; kısmen görünüyorsa görünüm ona kayar |
| `Super` + sol tıkla sürükle | Pencereyi taşı. Sürüklerken sağ tık: yüzen ↔ döşeli. Ekran kenarı duvar gibidir, görünüm kaymaz. |
| `Super` + sağ tıkla sürükle | Pencereyi boyutlandır (aşağıya bak). AUTO modunda diğerleri kalan alana sığar. |
| `Super` + sağ çift tık, pencerenin sol/sağ kısmında | Sütun tam genişliğe yayılır |
| `Super` + sağ çift tık, pencerenin üst/alt kısmında | Pencere yüksekliği otomatiğe döner |
| `Super` + orta tuşla (tekerleğe basılı) sürükle | Yatay: görünümü kaydır · dikey: workspace değiştir |
| İmleci sol üst köşeye götür | Genel bakış (overview) |

**Boyutlandırma (`Super` + sağ tık sürükle):** niri pencereyi 3×3'lük bir ızgaraya böler ve
imlecin olduğu yere göre hangi kenarın taşınacağını seçer: sol/sağ üçte bir sütun genişliğini,
üst/alt üçte bir pencere yüksekliğini değiştirir, köşeler ikisini birden. Tam ortadan tutarsan
hiçbir şey olmaz. Sütunun en üstteki penceresinde **üst** kenar hareket etmez; yüksekliği alt
kenardan değiştirirsin. Yüksekliği eski haline getirmek için `Super+Ctrl+R`.

**Kenarından tutarak boyutlandırma neden yok:** niri pencerelerin etrafına kendisi tutulacak bir
kenar koymuyor; kenardan boyutlandırma, uygulamanın kendi çizdiği çerçeveyle (CSD) çalışır.
`config.kdl`'deki `prefer-no-csd` uygulamalardan bu çerçeveyi çizmemelerini istediği için kenar
tutamakları da kayboluyor (niri belgelerinde de böyle yazıyor). `prefer-no-csd`'yi kaldırmak
da tam çözüm değil: GTK uygulamalarına tutamaklar geri gelir ama foot, Qt uygulamaları ve Brave
kendi başlık çubuklarını çizer, görünüm uygulamadan uygulamaya değişir ve bazılarında yine
tutamak olmaz. Bu yüzden `Super` + sağ tık her pencerede aynı çalışan yol.

### Monitörler

| Kısayol | İş |
|---|---|
| `Super+Shift+←/→/↑/↓` veya `Super+Shift+H/L/K/J` | O yöndeki monitöre odaklan |
| `Super+Shift+Ctrl+←/→/↑/↓` veya `Super+Shift+Ctrl+H/L/K/J` | Sütunu o yöndeki monitöre taşı |
| `Super+P` | Monitörün yerini seç (üst/alt/sol/sağ), bkz. [Ekranlar](#ekranlar) |

### Workspace'ler (her monitörde dikey dizilir)

| Kısayol | İş |
|---|---|
| `Super+1` … `Super+9` | O workspace'e git |
| `Super+Ctrl+1` … `Super+Ctrl+9` | Sütunu o workspace'e taşı |
| `Super+U` / `Super+I` veya `Super+PgDn` / `Super+PgUp` | Alt / üst workspace |
| `Super+Ctrl+U` / `Super+Ctrl+I` veya `Super+Ctrl+PgDn/PgUp` | Sütunu alt / üst workspace'e taşı |
| `Super+Shift+U` / `Super+Shift+I` veya `Super+Shift+PgDn/PgUp` | Workspace'in kendisini aşağı / yukarı taşı |
| `Super+Tab` | Önceki workspace |
| `Super+tekerlek ↑/↓` | Üst / alt workspace |
| `Super+Ctrl+tekerlek ↑/↓` | Sütunu üst / alt workspace'e taşı |
| `Super+tekerlek ←/→`, `Super+Shift+tekerlek ↑/↓` | Sol / sağ sütun |

### Boyut ve yerleşim

| Kısayol | İş |
|---|---|
| `Super+R` | Sütun genişliği: 1/3 → 1/2 → 2/3 |
| `Super+Shift+R` | Pencere yüksekliği: 1/3 → 1/2 → 2/3 |
| `Super+Ctrl+R` | Pencere yüksekliğini sıfırla |
| `Super+F` | Sütunu büyüt |
| `Super+Shift+F` | Tam ekran |
| `Super+Ctrl+F` | Sütunu boş alana yay |
| `Super+-` / `Super++` | Sütun genişliği −/+ %10 |
| `Super+Shift+-` / `Super+Shift++` | Pencere yüksekliği −/+ %10 |
| `Super+C` | Sütunu ortala |
| `Super+Ctrl+C` | Görünen sütunları ortala |
| `Super+,` / `Super+.` | Pencereyi soldaki/sağdaki sütuna kat ya da sütundan çıkar |
| `Super+W` | Sütunu sekmeli göster |
| `Super+V` | Pencereyi yüzen yap / döşemeye geri al |
| `Super+Shift+V` | Odağı yüzen ↔ döşeli pencereler arasında değiştir |

### Ekran görüntüsü

Görüntü **yalnızca panoya kopyalanır**, diske kendiliğinden yazılmaz: `Ctrl+V` ile istediğin
yere yapıştır. Sağ üstte önizlemeli bir bildirim çıkar:

- **Save**: `~/Pictures/Screenshots/` içine kaydeder (adı çekildiği an, ör. `2026-12-04_17-43-32.png`;
  iki kez basarsan ikinci kopya açılmaz). "Screenshot saved" bildirimindeki **Show in folder**
  klasörü açar.
- **Edit** ya da bildirimin kendisine tıklamak: swappy'de açar (aşağıda); orada `Ctrl+S`
  düzenlenmiş halini kaydeder.
- Bildirim birkaç saniye sonra kaybolur ama bildirim panelinde kalır; **Save** oradan da çalışır.
- Son 10 görüntü oturum boyunca RAM'de durur (`$XDG_RUNTIME_DIR/screenshots/`); daha eskisinin
  bildirimi kendiliğinden kapanır. Hepsi pano geçmişinde de (`Super+Ctrl+V`) önizlemeyle görünür.
- Sonradan kaydetmek: aramada **Save last screenshot**, terminalde `screenshot save`, pano
  geçmişinde resmin üstünde `Ctrl+Enter`.
- Her görüntüyü eskisi gibi otomatik kaydetmek istersen `~/.config/niri/local.kdl`'ye ekle:
  `screenshot-path "~/Pictures/Screenshots/%Y-%m-%d_%H-%M-%S.png"`. O zaman bildirim
  "Screenshot saved" olur (**Edit**, **Show in folder**).

Bildirimi `screenshot-watch.service` (`screenshot watch`) gösterir: niri'nin olay akışını dinler,
her ekran görüntüsünde panodaki resmin bir kopyasını alır. niri'nin kendi "Screenshot captured"
bildirimi swaync ayarında gizli. Düğmeler swaync'te görünür; mako'da (yedek) bildirime tıklamak
Edit'tir, kaydetmek için `screenshot save`.

| Kısayol | İş |
|---|---|
| `Print` veya `Super+Shift+S` | Alan seç |
| `Ctrl+Print` | Bütün ekran |
| `Alt+Print` | Odaktaki pencere |
| `Shift+Print` veya `Super+Alt+S` | Alan seç, sonra **swappy**'de üstüne çiz |
| `Super+Print` | Son ekran görüntüsünü swappy'de aç (yoksa panodaki resmi) |

**swappy** (`screenshot-edit`): dikdörtgen, ok, elips, yazı, fırça, bulanıklaştırma.
Tuşlar (küçük harf): `r` dikdörtgen · `a` ok · `o` elips · `t` yazı · `b` fırça ·
`d` bulanıklaştır · `Ctrl+B` renk ve kalınlık paneli · `Ctrl+Z` geri al · `Esc` kapat.
Büyük `R` / `G` / `B` rengi kırmızı / yeşil / mavi yapar. `Ctrl+S` düzenlenmiş halini `~/Pictures/Screenshots/`'a `-edited` ekiyle kaydeder, `Ctrl+C`
panoya kopyalar; ikisinden sonra pencere kendiliğinden kapanır. Pencere yüzen açılır.

### Ekran kaydı

Kayıtlar `~/Videos/Recordings/` içine (`.mp4`). Kayıt sürerken Waybar'ın sağında kırmızı
`REC 0:42` görünür; **ona tıklamak kaydı durdurur**. Durunca "Recording saved" bildirimi gelir,
"Show in folder" klasörü açar.

| Kısayol | İş |
|---|---|
| `Super+Alt+R` | Ekranın tamamını kaydet / durdur (odaktaki monitör) |
| `Super+Alt+Shift+R` | Alan seçip kaydet / durdur (slurp ile sürükle; `Esc` vazgeçer) |

- Ses kaydedilmez. Bilgisayarın sesiyle (mikrofon değil): `screen-record start --audio`
  (ya da `start region --audio`).
- Kodlayıcı: önce ekran kartı (`h264_vaapi`, az işlemci ve pil), açılmazsa yazılım (OpenH264),
  o da olmazsa VP8 (`.webm`). Fedora'nın ffmpeg'inde `libx264` yok, wf-recorder'ın varsayılanı
  da o olduğu için kodlayıcı hep açıkça seçilir. Hata olursa: `$XDG_RUNTIME_DIR/screen-record.log`.
  - Bu dizüstünde ekran kartıyla H.264 kodlama yok: Fedora'nın Intel sürücüsü (Kaby Lake,
    `libva-intel-media-driver`) yalnızca JPEG kodluyor. Kayıt OpenH264 ile yapılır; tam
    çözünürlükte (3200x1800) bir çekirdeğin ~%80'i (ölçüldü). RPM Fusion'ın sürücüsü kurulursa
    ekran kartı kendiliğinden kullanılır.
  - Daha küçük dosya ve ~%25 daha az işlemci için yarı çözünürlük (1600x900): `screen-record`
    başındaki `SIZE_FILTER="scale=iw/2:ih/2"`.
- Hızlı ayarlarda da var: `Record screen` (panel kapanınca başlar, kendisi kayda girmez).

### Bildirimler

| Kısayol | İş |
|---|---|
| `Super+N` | Hızlı ayarlar ve bildirim paneli (aç/kapa) |
| `Super+Shift+N` | Açık bildirimleri gizle (panelde kalırlar) |
| `Super+Ctrl+N` | Rahatsız Etme aç/kapa |
| `Super+M` | Medya kontrol kutusu (aç/kapa; sağ üstte açılır) |

### Medya tuşları (kilit ekranında da çalışır)

| Tuş | İş |
|---|---|
| Ses +/− , sessiz | `osd volume up/down/mute`, üst ortada gösterge |
| Mikrofon sessiz | `osd mic mute` |
| Parlaklık +/− | `osd brightness up/down` (en az %1) |
| Oynat/duraklat, ileri, geri | `playerctl` |

### Panel (Waybar) üzerinde fare

| Yer | Eylem |
|---|---|
| Workspace numarası | Tıkla: o workspace'e git |
| `AUTO` / `FREE` | Tıkla: düzen modunu değiştir (`Super+T` ile aynı). `----` = servis çalışmıyor |
| `AWAKE` · `NIGHT` · `ECO` / `PERF` | Yalnızca açıkken görünür. Tıkla: kapat (ECO/PERF → balanced) |
| `VPN` | Yalnızca VPN bağlıyken. Üstüne gel: hangi bağlantı |
| Saat | Tıkla: takvim. Tekrar tıkla, `Esc`'e bas ya da dışarı tıkla: kapanır. Üstüne gel: tam tarih. |
| `\|<` `>` / `\|\|` `>\|` ♪ başlık | Yalnızca bir çalar açıkken görünür. Önceki · oynat/duraklat · sonraki. Başlığa tıkla: kontrol kutusu (aşağıda), tekerlek: 5 sn ileri / geri, orta tık: önceki, sağ tık: sonraki. |
| `UPD 47` | Kurulabilecek güncelleme var (dnf + Flatpak). Üstüne gel: kaçı sistem, kaçı Flatpak · tıkla: terminalde güncelle (`sudo dnf upgrade --refresh`, sonra `flatpak update`; ikisi de onay sorar) · sağ tık: hemen yeniden say |
| `TMR 4:32` | Aramadan kurulan zamanlayıcı çalışırken (`timer 10m tea`): en yakınının kalan süresi, birden fazlaysa `+n`. Üstüne gel: hepsi · tıkla: arama `timer` ile açılır (Enter iptal eder) |
| `REC 0:42` (kırmızı) | Ekran kaydı sürerken. Tıkla: durdur |
| `MIC CAM SCR` (kırmızı) | Mikrofon / kamera / ekran paylaşımı kullanılırken. Üstüne gel: hangi uygulama |
| `FAIL n` | Bir servis çöktüğünde. Üstüne gel: adları · tıkla: ayrıntılar (terminalde) |
| `CPU` `MEM` `TEMP` | Yalnızca 15 sn boyunca yüksek kalırsa. Tıkla: GNOME System Monitor |
| `MIC off` | Mikrofon sessizdeyken. Tıkla: aç |
| `VOL` | Tıkla: hızlı ayarlar · orta tık: pavucontrol · sağ tık: sessiz · tekerlek: ses ±%5 |
| `LCD` | Tıkla: hızlı ayarlar · tekerlek: parlaklık ±%5 (parlaklık tuşları gibi gösterge açar) |
| `NET` | Tıkla: hızlı ayarlar · sağ tık: ağ bağlantıları penceresi |
| `BAT` / `AC` | Tıkla: hızlı ayarlar |
| `MSG` / `DND` / `QUIET` | `MSG`: geçmiş boş · `MSG •`: bildirim var · `DND`: Rahatsız Etme açık · `QUIET`: ekran paylaşılıyor, açılır bildirimler bekletiliyor. Tıkla: panel · sağ tık: Rahatsız Etme aç/kapa |
| Tepsi | Wi-Fi (nm-applet), Bluetooth (blueman) ve diğer uygulamalar |

**Tepsi simgeleri ve açık temalar:** Tepsi simgeleri, KDE'de seçili simge temasından gelir
(şu an Colloid). Colloid bu simgeleri sabit açık gri çiziyor; açık bir temada (rose-pine-dawn,
catppuccin-latte, açık duvar kağıdı) zeminde kayboluyorlardı. Bu yüzden açık temalarda tepsi
koyu küçük bir zeminin üstünde durur; koyu temalarda zemin yoktur. Zemin rengi temadan gelir
(`@tray`, `theme` üretir). KDE'de koyu simgeli bir tema seçersen koyu temalarda da görünür kalır.

---

## Waybar modülleri

Hangi modülün nerede durduğu `waybar/.config/waybar/config.jsonc` içindeki üç listede tanımlı:

```jsonc
"modules-left":   ["niri/workspaces", "custom/layout",
                   "custom/awake", "custom/night", "custom/power", "custom/vpn", "niri/window"],
"modules-center": ["clock"],
"modules-right":  ["custom/privacy", "custom/failed", "custom/system", "group/media", "tray",
                   "custom/mic", "wireplumber", "backlight", "network", "battery", "custom/notifications"],
```

Panel ekranın üstüne yapışık ve tam genişlikte; kenar boşluğu ve yuvarlak köşe yok, altta ince
bir çizgi var (`style.css` → `window#waybar`).

- **Takvim** (`clock` → `on-click`): `calendar-popup` küçük bir GTK penceresi açar. Ay ve gün
  adları her zaman İngilizce. Dışarı tıklamayı yakalamak için ekranı kaplayan saydam bir katman
  açar; boş masaüstüne tıklamak da kapatır. Renkleri temadan gelir (`themes/templates/panel.css`).
  Açılması ~0,3 sn sürer (Python + GTK her seferinde yeniden başlar).
- **Medya** (`group/media`): üç düğme (`custom/media-prev`, `-play`, `-next`) ve başlık (`mpris`).
  - Düğmeler `playerctl --follow` ile durumu izler. Çalar kapanınca playerctl boş satır yazar ve
    Waybar düğmeleri gizler.
  - Hepsi en son kullanılan çaları hedefler: Waybar'ın `mpris` modülü playerctld'yi izler,
    playerctl da playerctld çalışırken aynı çaları seçer.
  - Panelin fontunda medya simgeleri olmadığı için düz metin kullanılıyor (`|<`, `>`, `||`, `>|`).
  - Bar kalabalıklaşınca önce başlık kısalır (`…`), NET/VOL gibi yazılar değil (`max-length`).
- **Medya kutusu** (`mpris` → `on-click`, ya da `Super+M`): `media-popup` başlığın hemen altında
  küçük, yuvarlak bir kutu açar (Dynamic Island benzeri): kapak, başlık, sanatçı, çalar adı,
  sürüklenebilir ilerleme çubuğu, önceki · oynat/duraklat · sonraki.
  - Klavye: `Space` oynat/duraklat, `←` `→` 5 sn sar, `N` sonraki, `P` önceki,
    `Enter` çaların penceresine git, `Esc` kapat.
  - **Çaların penceresine gitmek:** üst satırdaki çalar adına (`BRAVE ↗`) tıkla ya da `Enter`.
    Pencere şu sırayla aranır: çaların kendi süreci (ya da içinde çaldığı terminal) → aynı
    uygulama (D-Bus adı, `DesktopEntry`, `Identity` ile niri'deki `app_id`) → başlığında parça
    adı geçen pencere (tarayıcıda o sekme açıksa). Eşitlikte en son kullanılan. Bulunamazsa
    çalardan kendini öne getirmesi istenir (MPRIS `Raise`); o da yoksa `↗` görünmez.
    Flatpak uygulamalarında (ör. Brave) süreç eşleşmez, uygulama adı eşleşir.
  - Kapanır: dışarı tıklayınca, `Esc`, aynı yere tekrar tıklayınca, ya da çalar kapanınca.
    Çalan bir şey yoksa sağ üstte kısa bir "Nothing playing" yazısı çıkar.
  - Barla aynı çaları gösterir (playerctld'nin en son kullanılanı).
  - Kapak: yerel dosya doğrudan okunur; internetteki kapak `~/.cache/media-popup`'a indirilir
    (en fazla 50 dosya tutulur). Kapak yoksa `♪`.
  - `--at-pointer`: imlecin altına ortalar (Waybar böyle çağırır); onsuz sağ üstte açılır.
  - Gölgeyi niri çizer (`rules.kdl` → `layer-rule`, `media-popup`). Renkler `panel.css`'ten.
  - Açılırken bardan aşağı kayar. Pencere baştan tam boyda açılır: niri, büyüyen bir katman
    penceresine yeni kare vermediği için boyu değişen pencerede animasyon donuyordu.

### Gerektiğinde görünen göstergeler

Normal bir anda bar eskisi gibi görünür. Aşağıdakiler yalnızca bir şey olduğunda çıkar, sonra
kendiliğinden kaybolur. Solda **senin açtığın modlar**, sağda **o an olup bitenler** durur.
Sağ yarı zaten dolu olduğu için modlar solda; orada pencere başlığı gerekirse kısalır.

| Gösterge | Ne zaman | Nasıl anlıyor |
|---|---|---|
| `AWAKE` | Hızlı ayarlar → Stay awake açıkken | `awake` scripti; swayidle bu sırada kilitlemez, ekranı kapatmaz |
| `UPD 47` | Güncelleme varken | `updates label`: `dnf check-upgrade -C` (ağsız; Fedora'nın `dnf-makecache.timer`'ının tazelediği sistem önbelleği) + `flatpak remote-ls --updates`. 3 saatte bir |
| `TMR 4:32` | Zamanlayıcı çalışırken | `timer-status`; arama penceresinin `$XDG_RUNTIME_DIR/launcher-timers/` dosyaları (saniyede bir, yalnızca zamanlayıcı varken) |
| `REC 0:42` | Ekran kaydı sürerken | `screen-record`'un durum dosyası ve wf-recorder süreci (saniyede bir; kayıt yokken yalnızca dosya kontrolü) |
| `NIGHT` | Hızlı ayarlar → Night light açıkken | `night-light.service` (wlsunset) çalışıyor mu |
| `ECO` / `PERF` | Güç profili balanced değilken | tuned-ppd'nin D-Bus sinyali (anında) |
| `VPN` | Trafik bir VPN'den geçerken | Cisco (`cscotun*`), NetworkManager VPN/WireGuard, varsayılan rota. **Tailscale** hep açık olduğu için yalnızca exit node kullanılırken sayılır. |
| `MIC CAM SCR` | Mikrofon, kamera ya da ekran paylaşımı kullanılırken | Mikrofon: PipeWire kayıt akışları (pavucontrol'ün seviye göstergeleri ve hoparlör dinleyenler sayılmaz). Kamera: `/dev/video*`'yu açık tutan süreçler. Ekran: `niri msg casts`. 2 sn'de bir bakar. |
| `FAIL n` | Bir systemd servisi (kullanıcı ya da sistem) çöktüğünde | systemd'nin D-Bus sinyali. Silmek için: `systemctl --user reset-failed` |
| `CPU` `MEM` `TEMP` | CPU %80, bellek %85, sıcaklık 85 °C üstünde **15 sn kalırsa** | 5 sn'de bir ölçer; kısa sıçramalarda yanıp sönmez. Eşikler `bar-status` başında. |
| `MIC off` | Mikrofon sessizdeyken (görüşmelerde hatırlatma) | `pactl subscribe` (anında) |

Hepsi `bar-status`, `awake` ve `night-light` scriptlerinden gelir. Modül boş metin yazınca Waybar
onu gizler ve yer kaplamaz. Kurallar `./check.sh` içinde örnek verilerle sınanır
(`bar-status selftest`).

**Neden Waybar'ın kendi modülleri değil (Waybar 0.14'te test edildi):**

- `wireplumber` (mikrofon için) boş format'ta gizlenmiyor, boş bir kutu olarak yer kaplıyor.
- `systemd-failed-units` bir kez gizlendikten sonra bir daha görünmüyor.
- `cpu` / `temperature` anlık değere bakıyor. Bu laptop kısa yüklerde hemen 85 °C'yi geçtiği için
  gösterge yanıp sönüyordu.
- `privacy` metin değil simge gösteriyor ve kamerayı yalnızca PipeWire üzerinden görüyor;
  tarayıcılar kamerayı çoğunlukla doğrudan `/dev/video*` ile açar.

- **Kaldırmak:** Listeden sil.
- **Yer değiştirmek:** Listeler arasında taşı.
- **Eklemek:** Listeye adını yaz ve altına ayar bloğunu ekle. Örnek, disk doluluğu:

  ```jsonc
  "modules-right": [..., "disk", "wireplumber", ...],
  "disk": {
      "path": "/",
      "format": "<span alpha='55%'>DSK</span> {percentage_used}%"
  },
  ```

  Aralık için `style.css`'teki `#wireplumber, #backlight, #network, #battery { padding: … }`
  listesine `#disk` ekle.

Modüllerin bütün seçenekleri man sayfalarında: `man waybar-clock`, `man waybar-battery`,
`man waybar-niri-workspaces`… Liste için: `ls /usr/share/man/man5 | grep waybar`.

Ne zaman ne yapılır:

- `style.css` ya da tema renkleri değiştiğinde Waybar kendisi yenilenir (`reload_style_on_change`).
- `config.jsonc`'yi değiştirdiysen: `systemctl --user restart waybar`.
- **`reload` ya da SIGUSR2 kullanma.** Waybar 0.14 bu yolla eski barları kapatmadan yenilerini
  açıyor, tepsi simgeleri de yeni barlara gelmiyor.

Panelin renkleri `style.css`'e değil temaya ait; `@accent`, `@fg` gibi adlar kullanılır.

---

## Hızlı ayarlar ve bildirimler

Bildirimleri ve hızlı ayarlar panelini **SwayNotificationCenter** (swaync, resmi Fedora reposu)
gösterir. Yalnızca niri oturumunda başlar; KDE'nin bildirimlerine dokunmaz.

**Paneli açmak:** Waybar'da `VOL`, `LCD`, `NET`, `BAT` ya da `MSG`'ye tıkla ya da `Super+N`.
Kapatmak: tekrar tıkla, `Esc`'e bas ya da panelin dışına tıkla.

Panelde yukarıdan aşağıya:

| Bölüm | Ne yapar |
|---|---|
| `Settings ▼` | All settings (ayarlar penceresi) · Displays (ayarlar penceresinin Displays sayfası) · Sound (pavucontrol) · Network (nm-connection-editor) · Bluetooth (blueman-manager) |
| `Lock` | Ekranı kilitler |
| `Power ▼` | Log out · Restart · Shut down. fuzzel'de onay ister; listede ilk sıradaki `Cancel`, yani Enter'a hemen basmak iptal eder. |
| Wi-Fi | Aç/kapa (`nmcli radio wifi`) |
| Bluetooth | Aç/kapa (`bluetoothctl power`; rfkill ile kapatılmışsa önce onu kaldırır) |
| Do not disturb | Açıkken bildirimler açılır pencerede görünmez, yalnızca panelde birikir. Waybar'da `DND`. |
| Microphone | Mikrofonu sessize al / aç. Sessizken Waybar'da `MIC off`. |
| Power saver / Performance | Güç profili (tuned-ppd üzerinden, şifre istemez). İkisi de kapalıysa Balanced. |
| Auto layout | AUTO ↔ FREE, `Super+T` ile aynı (bkz. [Otomatik düzen](#otomatik-düzen-auto--free)) |
| Window gaps | Açık: pencereler arasında ve ekran kenarında 12 px boşluk, bütün pencerelerin köşeleri yuvarlak. Kapalı (varsayılan): pencereler bitişik, köşeler düz. Anında uygulanır, kalıcıdır; açıkken `~/.local/state/settings/gaps.kdl` vardır. Boyutu `quick-settings`'teki `GAPS`. Aramada da var ("gaps"). |
| Night light | Ekran renklerini sıcak tona çeker (wlsunset, 4000 K). Açıkken gün içinde de sıcak kalır; oturumdan çıkınca kapanır. Waybar'da `NIGHT`. wlsunset kurulu değilse kurulum komutunu bildirimle söyler. |
| Stay awake | Ekranı açık tutar: boşta kilit ve ekran kapatma durur. Uyku öncesi kilit yine çalışır. Oturumdan çıkınca kapanır. Waybar'da `AWAKE`. |
| Record screen | Ekran kaydını başlatır (panel kapandıktan sonra) / durdurur. Waybar'da `REC`. |
| Screenshot | Paneli kapatıp alan seçtirir (`Print` ile aynı) |
| Edit screenshot | Son ekran görüntüsünü swappy'de açar (`Super+Print` ile aynı) |
| `VOL`, `LCD` | Ses ve laptop ekranı parlaklığı kaydırıcıları |
| Medya | Bir çalar açıksa: başlık, önceki · oynat/duraklat · sonraki |
| Notifications | Bildirim geçmişi. Bildirime tıkla: uygulamasını açar · `×`: kapat · `Clear`: hepsini sil |

**Açılır bildirimler:**

- Sağ üstte, panelin hemen altında görünürler. Normal bildirim 6 sn, düşük öncelikli 4 sn kalır;
  kritik olanlar sen kapatana kadar durur.
- Kenar rengi önceliği gösterir: soluk = düşük, vurgu = normal, kırmızı = kritik.
- Aynı uygulamanın bildirimleri panelde gruplanır.
- Ses/parlaklık göstergesi (`osd`) de bir bildirimdir ama geçmişe yazılmaz. Artık üst ortada
  değil, diğer bildirimlerle birlikte sağ üstte çıkar; swaync bütün bildirimleri tek yerde gösteriyor.

**Ekran paylaşırken:** ekranı ya da bir pencereyi paylaştığın sürece (toplantı, sunum; panelde
`SCR`) açılır bildirimler gösterilmez, panelde birikir; paneldeki `MSG` bu sürede `QUIET` olur.
Paylaşım bitince her şey eskisi gibi. (`bar-status privacy` swaync'e `screen-sharing` adlı bir
engelleyici ekler/kaldırır; elle: `swaync-client -In`.)

**Ekran paylaşırken gizlenenler:** yayını izleyenler şunları siyah bir kutu olarak görür (sen
ekranında normal görürsün; `Print` ile ekran görüntüsü etkilenmez): parola yöneticileri (Proton
Pass, KeePassXC, Bitwarden), arama penceresi (pano geçmişi, dosya adları), bildirimler ve
bildirim paneli. Kural: `niri/.config/niri/rules.kdl` → `block-out-from "screencast"`.

**Pil ve USB disk bildirimleri** (`device-notify.service`; KDE'de bunları Plasma yapıyordu,
niri'de yapan yoktu):

- **Pil azalınca:** eşikler UPower'ın kendi seviyeleri (`/etc/UPower/UPower.conf`; Fedora'da
  %20 **Battery low**, %5 **Battery critically low**, %2'de sistem kendisi uyku/kapanma yapar).
  Bildirim, sistemin kendi kararıyla aynı anda gelir; ayrı bir eşik ayarı yok. Tek bildirim
  var: seviye değişince yerine yenisi geçer, şarja takınca kendiliğinden kapanır. Kritik uyarı
  sen kapatana kadar durur ve sistemin birazdan ne yapacağını yazar (uyku, hazırda bekletme ya
  da kapanma). Pili olmayan bir bilgisayarda hiçbir şey yapmaz.
- **USB disk takılınca:** diskin adıyla bir bildirim ve iki düğme. **Open** diski bağlar ve
  dosya yöneticisinde açar (Settings → Default apps → Files), **Eject** güvenle çıkarır ve
  "can be removed" yazar; disk meşgulse nedenini ve **Try again** düğmesini gösterir. Disk
  kendiliğinden bağlanmaz. Disk çıkarılınca bildirim kaybolur. Ağ klasörleri (GNOME Online
  Accounts), iç diskler ve telefonlar sayılmaz.
- Takılı diskler aramada da var: `Alt+Space` → diskin adı ya da `eject` → **Open …** / **Eject …**.
- İkisi tek bir küçük süreçte (~15 MB): `bin/.local/bin/device-notify`.

**Bilinen sınırlar:**

- Hızlı ayarlar ve bildirim geçmişi **aynı panelde**. swaync tek panel kullanıyor; GNOME'daki
  gibi iki ayrı menü yok.
- Panelde **Wi-Fi ağ listesi yok**. Ağ seçmek için: `Alt+Space` → `wifi` (ya da ağın adı), tepsideki
  Wi-Fi simgesi (nm-applet) ya da `Settings ▼` → Network.
- Düğmelerin açık/kapalı hali panel açılırken okunur. Panel açıkken Power saver'dan doğrudan
  Performance'a geçersen Power saver düğmesi panel kapanıp açılana kadar yanık görünür. Wi-Fi'yi
  başka yerden değiştirirsen de düğme bir sonraki açılışta güncellenir.
- Parlaklık kaydırıcısı yalnızca laptop ekranını (`intel_backlight`) ayarlar; harici monitörler
  değişmez. Ses kaydırıcısı varsayılan çıkışı ayarlar; çıkış seçmek için `Settings ▼` → Sound.
- Paneldeki düğme yazıları düz metin, çünkü panelin fontunda simge yok.
- Night light'ın sıcaklığı: Settings → Displays → Warmth (sağa doğru daha sıcak; açıksa anında
  uygulanır). Varsayılan 4000 K, `night-light.service` içinde.
- **Otomatik gece ışığı:** Settings → Displays → **Turn on automatically**. Her akşam 19:00'da
  açılır, sabah 07:00'de kapanır; bilgisayar o saatte uykudaysa uyanınca, kapalıysa oturum
  açılışında yetişir. Arada düğmeyle ya da paneldeki `NIGHT`'a tıklayarak elle açıp kapatabilirsin;
  bu bir sonraki geçişe kadar geçerli. Varsayılan kapalı. Saatleri değiştirmek:
  `night-light-auto.timer` + `night-light` → `ON_AT`/`OFF_AT`.

**Ayar dosyaları:**

- `swaync/.config/swaync/config.json`: panelin bölümleri, düğmeler, zaman aşımları.
  - Seçenekler: `man 5 swaync`, şema: `/etc/xdg/swaync/configSchema.json`. `./check.sh`
    config'i bu şemaya göre doğrular.
  - Değiştirdikten sonra: `swaync-client --reload-config`.
  - JSON yorum satırı kabul etmediği için açıklamalar bu README'de.
- `swaync/.config/swaync/style.css`: görünüm. Renkler temadan gelir
  (`themes/templates/swaync.css`); tema değişince `theme` swaync'e yeni renkleri kendisi okutur.
  Elle değiştirdikten sonra: `swaync-client --reload-css`.
- `bin/.local/bin/quick-settings`: düğmelerin komutları. Elle de çalışır, ör.
  `quick-settings wifi status`, `quick-settings bluetooth status`.
- **Düğme eklemek:** `config.json` → `"buttons-grid"` → `"actions"` listesine ekle:

  ```json
  { "label": "My toggle", "type": "toggle",
    "command": "sh -c '...'", "update-command": "sh -c '... echo true ya da false'" }
  ```

  swaync komutları kabuk olmadan çalıştırır; `~` ve `$HOME` için `sh -c` şart. Aç/kapa
  düğmesinde tıklamadan sonraki hal `SWAYNC_TOGGLE_STATE` (`true`/`false`) değişkeninde gelir.

**Komutlar:**

```bash
swaync-client -t              # paneli aç/kapa
swaync-client -d              # Rahatsız Etme aç/kapa
swaync-client -C              # bütün bildirimleri sil
systemctl --user status swaync
journalctl --user -b -u swaync
```

**mako (yedek):** Eskiden bildirimleri mako gösteriyordu. Config'i repoda duruyor. mako artık
yalnızca swaync kurulu değilse başlıyor (`mako.service.d/niri-only.conf` →
`ConditionPathExists=!/usr/bin/swaync`). swaync'i kaldırırsan
`./install.sh --skip-packages --skip-fonts` çalıştır: niri'ye swaync yerine mako'yu bağlar, bir
sonraki girişte bildirimler mako'yla eskisi gibi görünür; panel ve `MSG` modülü görünmez, `Super+N`
bir şey yapmaz. (swaync'i geri kurarsan aynı komut.)

İkisi aynı anda bağlanmaz: aynı D-Bus adını (`org.freedesktop.Notifications`) sahiplenirler, systemd
ikisini birden yüklerse adı rastgele birine verir. Adı mako kaparsa swaync çöktüğünde yeniden
başlayamaz (`systemctl --user status swaync` → `Loaded: error … File exists`).

---

## Dock

Alt kenarda en çok kullandığın uygulamalar. Pencerelerden yer almaz, yalnızca gerekince görünür:

- **Boş workspace'te** (boş bir workspace'e geçince ya da son pencereyi kapatınca), odaktaki monitörde.
- **Genel bakışta** (`Super+O` ya da imleci sol üst köşeye götür).
- **Fareyi ekranın alt kenarına itince** (ortaya doğru, ~¼ saniye bekle). Fare dock'tan çıkınca
  kaybolur.

Bir pencere açılınca kendiliğinden gizlenir. Tam ekran pencerenin (ör. video) üstünde çıkmaz.

| Ne | Ne yapar |
|---|---|
| Sol tık | Uygulamanın penceresine gider (başka workspace'teyse oraya geçer). Tekrar tıkla: aynı uygulamanın sıradaki penceresi. Açık değilse başlatır. Genel bakıştaysan genel bakışı da kapatır. |
| Orta tık | Yeni pencere |
| Sağ tık | Open / New window · Pin to dock / Unpin from dock · Don't suggest · Close window(s) |
| Simgenin altındaki işaret | Nokta: uygulama açık · uzun çizgi: odaktaki uygulama · soluk simge: açılıyor |

**Hangi uygulamalar:**

- Önce **sabitlediklerin** (sağ tık → **Pin to dock**), sabitleme sırasıyla.
- Sonra **en çok kullandıkların**, toplam 8'e kadar. Kullanım, uygulamanın penceresinin odakta
  kaldığı süre: her seferinde en fazla 10 dakika sayılır (bilgisayar başında değilken şişmesin),
  puanlar 14 günde yarıya iner, yani yeni alışkanlıklar eskilerin önüne geçer. İlk gün liste,
  arama penceresinden (`Alt+Space`) hangi uygulamaları açtığından başlar.
- İnce çizginin sağında: listede olmayan ama şu an açık olan uygulamalar (en fazla 6).
- Önerilmesini istemediğin uygulama: sağ tık → **Don't suggest**. Geri almak için onu sabitle ya
  da `~/.local/state/dock/state.json`'daki `hidden` listesinden sil.
- Komut satırından: `dock pin org.kde.dolphin` (ya da adıyla: `dock pin Dolphin`), `dock unpin …`,
  `dock list` (şu an ne gösterdiğini ve kullanım puanlarını yazar).

**Ayarlar:** Sayılar betiğin başındaki sabitlerde (`bin/.local/bin/dock`): `MAX_APPS` (8),
`MAX_OPEN` (6), `ICON` (32 px), `HOVER_DELAY` (250 ms), `HIDE_DELAY` (400 ms). Renkler temadan
gelir (`panel.css`) ve tema değişince anında uygulanır; ipucu ve menü fontu `font` komutuyla değişir.

**Bilinen sınırlar:**

- Harici monitör laptopun **üstündeyse** monitörün alt kenarı bir duvar değil, laptop ekranına
  geçit: fare orada durmadan geçer, dock alt kenardan açılmaz. O monitörde boş workspace ve genel
  bakış yine çalışır. Laptopun alt kenarı ve yanda duran monitörler sorunsuz.
- Dock gizliyken ekranın en altındaki 2 piksellik şerit (dock'un genişliğinde, ortada) fareyi
  dock'a verir; altındaki pencerenin o 2 pikseline tıklanamaz.

**Kapatmak:** `install.sh` içindeki `NIRI_SERVICES` listesinden `dock.service`'i sil,
`systemctl --user remove-wants niri.service dock.service` ve `systemctl --user stop dock`.
**Ayrıntılı günlük:** `systemctl --user edit dock` → `[Service]` altına `Environment=DOCK_DEBUG=1`,
sonra `systemctl --user restart dock` ve `journalctl --user -u dock -f`.

---

## Font

Masaüstü tek font ailesi kullanır. **Settings → Appearance → Font** (ya da `Super+S`) değiştirir:
karolar, fontların kendi yüzleriyle çizilmiş önizlemedir; seçim terminali, paneli, aramayı,
menüleri, bildirimleri ve kilit ekranını tek dokunuşta değiştirir. Komut satırından:

    font list            # katalog (* = seçili, kurulu olmayanlar işaretlenir)
    font set <ad>        # her yere uygula
    font current         # geçerli seçim
    font pick            # fuzzel menüsünden seç
    font apply           # kayıtlı seçimi geri getir (elle düzenledikten sonra)

Katalog — Settings'in karoları bunlar; boyutlar fontun tasarımına göre ayrı ayrı ayarlı
(piksel fontlar tam ızgara katlarında, vektör fontlar okunabilir kütleyle):

| Font | Görünüm | Kurulum | Panel/foot boyutu |
|---|---|---|---|
| Departure Mono | pixel · retro | adım 3 | 11 px |
| JetBrains Mono | clean · minimal | `jetbrains-mono-fonts` | 12 px |
| IBM Plex Mono | retro-fütüristik | `ibm-plex-mono-fonts` | 12 px |
| Cozette Vector | pixel · retro | adım 3b | 12 px |
| Monocraft | fütüristik · pixel | adım 3b | 13 px |
| Monaspace Neon | fütüristik · minimal | adım 3b | 12 px |
| Hack | clean · italik (Ptyxis görünümü) · **varsayılan** | `source-foundry-hack-fonts` | 14 px |

Alacritty bu piksel boyutundan punt hesaplar (px × 72/96; örneğin Departure'da 8.25 punt),
kilit ekranı aygıt pikselini (× 2). Alacritty'de Hack 11 puntu korur — Ptyxis görünümünün aynısı.
Yeni font eklemek istersen: `bin/.local/bin/font` → `FONTS` sözlüğüne bir satır + kurulum adımı.

Departure Mono **11 px ve katlarında** (22, 33…) piksel-mükemmel görünür. Laptop ekranı
ölçek 2'de olduğu için 11 px orada 22 fiziksel piksel olur; harici monitörde (ölçek 1) 11 px.
İkisi de keskin.

| Yer | Satır |
|---|---|
| Terminal | `foot/.config/foot/foot.ini` → `font=`, `font-bold=`, `font-italic=`, `font-bold-italic=` |
| Terminal (alacritty) | `alacritty/.config/alacritty/alacritty.toml` → `[font]` → `size =` (punt) ve `family =`/`style =` blokları |
| Panel | `waybar/.config/waybar/style.css` → `font-family`, `font-size` |
| Arama penceresi | `bin/.local/bin/launcher` → `CSS` (`font-family`, `font-size`) |
| Menüler (fuzzel) | `fuzzel/.config/fuzzel/fuzzel.ini` → `font=` |
| Bildirimler ve hızlı ayarlar paneli | `swaync/.config/swaync/style.css` → `font-family`, `font-size` |
| Kilit ekranı | `themes/templates/swaylock.conf` → `font=`, `font-size=`, ardından `theme apply` |

`font` komutu bu satırların hepsini yazar; seçim `~/.local/state/font.json`'da durur.
Elle düzenledikten sonra `font apply` kayıtlı seçimi geri getirir.

Başka bir fonta geçersen:

- Adını öğrenmek için: `fc-list : family | grep -i <ad>`. Örneğin resmi repodaki `jetbrains-mono-fonts`.
- Departure Mono'nun kalın sürümü olmadığı için `foot.ini`'deki `font-bold/italic` satırları ve
  `bold-text-in-bright` var. Kalın sürümü olan bir fontta bu satırları silebilirsin.
  Alacritty'de böyle bir kısıt yok: Hack'in kalın ve kalın-italik yüzleri var;
  `alacritty.toml`'daki `normal/bold/italic/bold_italic` blokları bu yüzleri tanımlar.

---

## Terminal renkleri

Terminalin renkleri masaüstü temasından ayrı seçilir: sistem sakura (koyu) kalırken terminal
açık olabilir, ya da tersi. Alacritty ve foot ikisi de bu seçimi kullanır.

- **Seçmek:** `Super+S` → Appearance → Terminal → Colors. Üst sırada koyu şemalar, her birinin
  altında açık ikizi. Tıklayınca açık terminal pencereleri de anında yeni renklere geçer.
- **Hızlı açık/koyu:** `Alt+Space` → `terminal light` yaz → **Terminal light/dark** geçerli
  şemanın ikizine geçer. Şemanın adı da aranır (ör. `gruvbox light`).
- **Bir tuşa bağlamak:** Settings → Shortcuts → **Add shortcut**, komut
  `~/.local/bin/theme terminal toggle`.
- **Komut satırından:**

  ```bash
  theme terminal                     # şemalar (* = geçerli)
  theme terminal catppuccin-latte    # bir şema
  theme terminal toggle              # açık ↔ koyu ikiz; light / dark: doğrudan o hali
  theme terminal desktop             # masaüstü temasının renkleri: tema değişince terminal de değişir
  ```

| Şema | Hali | İkizi |
|---|---|---|
| **Ayu Mirage** (varsayılan; Ptyxis'teki görünüm) | koyu | Ayu Light |
| **Catppuccin Mocha** | koyu | Catppuccin Latte |
| **Gruvbox Dark** | koyu | Gruvbox Light |
| **Desktop colors** | temanınki | yok: `toggle` / `light` / `dark` Ayu'ya geçer |

**Nasıl çalışır:** seçim `~/.local/state/theme/state.json`'da (`"terminal"`). `theme` şemayı
iki dosyaya yazar: `~/.local/state/theme/alacritty.toml` (Alacritty onu `[general]` →
`import` ile içe aktarır) ve `~/.local/state/theme/foot.ini` (açık foot pencerelerine kaçış
dizileri gider). Alacritty hangi dosyaları izleyeceğine pencere açılırken karar verir; renk
dosyası o sırada yoksa ya da pencere bu özellikten önce açılmışsa onu izlemez. Bu yüzden
`theme` her seçimden sonra ana `alacritty.toml`'un zamanını da günceller (`touch`): Alacritty
ana dosyayı her zaman izler, onu yeniden yüklerken renk dosyasını da baştan okur. Masaüstü teması
ya da duvar kağıdı değişince terminal renkleri değişmez (Desktop colors seçiliyse değişir).
Repodaki `alacritty.toml`'a `[colors.*]` renkleri yazma: ana dosyadaki değerler içe aktarılanları
ezer, seçim işlemez.

**Yeni şema eklemek:** tek bir dosya.

```bash
cp ~/dotfiles/themes/terminal/ayu-mirage.toml ~/dotfiles/themes/terminal/benim.toml
# benim.toml'u düzenle: name, variant ("dark" ya da "light"), pair (ikizinin dosya adı), [colors]
theme terminal benim
```

`[colors]` içinde zorunlu olanlar: `background`, `foreground`, `color0` … `color15`. İsteğe
bağlı: `cursor`, `cursor_text`, `selection_background`, `selection_foreground`, `url` (yazılmazsa
yazı ve zemin renginden türetilir). Yeni dosya Settings'te kendiliğinden bir karo olur;
`~/dotfiles/check.sh` her şemayı foot ve Alacritty için doğrular.

---

## Terminal saydamlığı

Terminalin zemini yarı saydamdır. Arkada duvar kağıdı bulanık görünür, yazı opak kalır.

- **Ne kadar saydam:** Settings → Appearance → Terminal → Opacity (50–100 %, varsayılan 80).
  Değer `~/.local/state/settings/settings.json`'da (`terminal_opacity`) durur; `theme` onu
  foot'un renk dosyasına `alpha=0.8` gibi yazar. 1 opak, daha küçük sayı daha saydam (0.8
  belirgin, 0.95 hafif). Değişiklik yeni açılan terminallerde geçerli olur.
  Repo'daki `foot.ini`'de renk bölümü yok, çünkü adı foot sürümüne bağlı: 1.26'dan önce
  `[colors]`, sonra `[colors-dark]` (1.28 eski adı tanımıyor). `theme` kurulu foot'a bakıp
  doğrusunu yazar.
  Alacritty'nin karşılığı: `alacritty/.config/alacritty/alacritty.toml` → `[window]` →
  `opacity` (Ptyxis görünümüyle 1.0, opak); config canlı yenilendiği için
  değişiklik açık pencerelere de uygulanır.
- **Bulanıklık:** niri yapar (`niri/.config/niri/rules.kdl` → foot kuralı → `background-effect`).
  Alacritty opak göründüğü için bulanıklık ona uygulanmaz; saydam yapmak istersen foot
  kuralına eklemek gerekir.
  Arkada yalnızca duvar kağıdı görünür, altta kalan başka pencereler görünmez.
  - Bulanıklık olmasın, düz saydam olsun: o kuraldaki `blur true` satırını sil.
  - Bulanıklığın gücü: `niri/.config/niri/config.kdl`'e, en üst düzeye (`layout {}` içine değil)
    `blur { passes 3; offset 3 }` ekle; bunlar varsayılan değerler.
    `offset` büyüdükçe daha yumuşak ve ek maliyetsiz; bozulma görülürse `passes`'i artır.
- **Tamamen opak:** Opacity'yi 100 % yap (Alacritty zaten opak).
- `theme` renkleri değiştirirken saydamlığı değiştirmez; açık terminaller de saydamlıklarını korur
  (renkler terminal şemasından gelir, bkz. [Terminal renkleri](#terminal-renkleri)).

---

## Ekranlar

Dosya: `~/.config/niri/local.kdl` (bu bilgisayara özel, repoda değil; bkz.
[local.kdl](#bu-bilgisayara-özel-ayarlar-localkdl)). Bağlı ekranları görmek için: `niri msg outputs`.

- **Laptop ekranı (`eDP-1`):** Konumu (0,0). Ölçek yazılı değilse niri ekranın boyutuna göre
  seçer. Bu bilgisayarda ölçek **2**, mantıksal 1600×900. Daha fazla alan için `scale 1.85` yaz
  (KDE'deki değer); piksel font o zaman biraz yumuşar.
- **Harici monitörün yeri:** Settings → Displays (`Super+S`) ya da `Super+P` ile açılan menü:
  *Above / Below / Left of / Right of the laptop* ve *Automatic (right)*. Seçtiğin anda uygulanır.
  - **Her monitör kendi yerini hatırlar.** niri monitörleri marka, model ve seri numarasıyla
    tanıdığı için seçim o monitöre bağlanır. Bir kez ayarlarsın, sonra takınca kendiliğinden
    yerine geçer. Evde ve okulda ayrı monitörler varsa ikisi için de bir şey yapmana gerek kalmaz.
  - **Hiç ayarlanmamış monitör** otomatik olarak laptopun **sağına**, üstler hizalı gelir.
  - **Üstte/altta** seçeneği monitörü laptopa göre ortalar, **solda/sağda** üst kenarları hizalar.
  - **Komut satırından:** `displays above|below|left|right`, unutturmak için `displays auto`,
    kayıtlıları görmek için `displays list` (`*` = şu an bağlı).
  - Birden fazla harici monitör bağlıysa ayar odaktaki monitöre uygulanır (o an farenin/odağın olduğu).
  - Seçimler `~/.local/state/displays/` içinde, repo'da değil; `config.kdl` oradaki `niri.kdl`'yi okur.
    Fare bir ekrandan ötekine yalnızca birbirine değen kenarlardan geçer.
- **Monitör takılınca bar:** Waybar 0.14 yeni takılan ekranda barı bazen hiç çizmiyor ama yerini
  ayırıyor; ekranın üstünde bar yüksekliğinde boş bir şerit kalıyor. En çok monitör takılırken bir
  an kopup geri bağlanınca oluyor. `displays-watch` servisi bunu bekler: yeni bir ekran gelip 2 saniye
  öyle kalınca Waybar'ı yeniden başlatır (bar ~2 saniye kaybolup geri gelir; çıkarınca bir şey
  yapmaz; dock'u da yeniler). Günlük: `journalctl --user -u displays-watch`. Şerit yine de kalırsa:
  `~/.local/bin/session restart waybar`.
- **Kapak kapalıyken:** niri iç ekranı kendisi kapatır, harici monitörü (0,0)'a alır ve laptop
  ekranındaki workspace'leri harici monitöre taşır. Kapak açılınca geri getirir. Harici monitör
  bağlıysa sistem uykuya geçmez, bağlı değilse uyur (logind varsayılanı). Kontrol etmek için
  kapak kapalıyken: `niri msg outputs` (eDP-1 "Disabled" görünmeli) ya da
  `journalctl --user -b -u niri | grep lid`.
- **Ekranın dışına taşan pencereler laptop ekranında değildir.** niri'de her workspace sağa ve sola
  sonsuz uzanan bir şerit; sığmayan sütunlar ekranın kenarının ötesinde bekler. Bu, kapak açık
  ya da kapalı fark etmeden böyledir. AUTO modunda ([Otomatik düzen](#otomatik-düzen-auto--free))
  servis sütunları ekrana sığdırır; FREE modunda ya da servis kapalıyken şerit niri'nin
  bildiği gibi çalışır. Gezinmek için `Super+H/L`, `Super+Home/End` ya da `Super+O` (genel bakış). Pencere sürüklerken ekran kenarında görünümün kayması kapalı
  (`input.kdl` → `dnd-edge-view-scroll`, `trigger-width 0`). niri varsayılanına dönmek için o bloğu sil.
- **Belirli bir monitöre özel ayar** (ör. 120 Hz modu): `local.kdl`'ye `niri msg outputs` çıktısındaki marka-model-seri adıyla ekle:

  ```kdl
  output "Dell Inc. DELL XXXX ABC123" {
      mode "1920x1080@120.000"
      scale 1
  }
  ```

  Dikkat: yerini `displays` ile ayarladığın bir monitörü buraya da yazarsan niri iki bloğu
  birleştirmez, yalnızca birini kullanır; o monitörün ya konumu ya modu kaybolur.

Touchpad (dokunarak tıklama, doğal kaydırma, imleç hızı): Settings → Touchpad. Touchpad'in
varsayılanları: `niri/.config/niri/input.kdl`. Klavye düzeni sistemden gelir; başka bir düzen
için `local.kdl`.

---

## Kilit ve boşta kalma

- **Elle kilit:** `Super+Alt+L`.
- **Süreler:** Settings → Screen lock (1 dk … 1 saat). Varsayılan:
  - 5 dakika boşta → kilit
  - 30 saniye sonra → ekranlar kapanır
  - Uykudan önce → kilit (her zaman)

  Varsayılanlar `systemd/.config/systemd/user/swayidle.service` içinde; uygulamanın seçtiği süre
  `~/.local/state/settings/services.env`'e yazılır ve swayidle hemen yeniden başlatılır.
- **Kilit ekranının görünümü:** `themes/templates/swaylock.conf`, ardından `theme apply`.
- Video izlerken tarayıcılar ve oynatıcılar boşta kalmayı kendileri engeller.
- **Stay awake** (hızlı ayarlar ya da `awake on`): kilit ve ekran kapatma, sen kapatana ya da
  oturumdan çıkana kadar durur. Waybar'da `AWAKE` görünür; tıklayınca kapanır. Kapağı kapatınca
  ekran yine kilitlenir (uyku öncesi kilit `awake`'ten etkilenmez).

---

## Bir şey bozulursa

**1. Neyin bozulduğunu bul:**

```bash
~/dotfiles/check.sh
```

Her bileşen için `ok` ya da `FAIL` ve hatanın satırını gösterir.

**2. niri config hatası:** niri son geçerli config'le çalışmaya devam eder ve ekranda bir hata
bildirimi gösterir. Ayrıntı için: `niri validate`.

**3. Günlükler:**

```bash
journalctl --user -b -u niri          # niri
journalctl --user -b -u waybar        # panel
journalctl --user -b -u layout-mode   # otomatik düzen
journalctl --user -b -u swaync        # bildirimler ve hızlı ayarlar paneli
journalctl --user -b -u launcher      # arama penceresi (Alt+Space)
journalctl --user -b -u clipboard-history   # pano geçmişi
journalctl --user -b -u screenshot-watch    # ekran görüntüsü bildirimi
systemctl --user status waybar swaync swaybg swayidle theme-apply niri-polkit layout-mode launcher clipboard-history screenshot-watch device-notify
systemctl --user restart waybar       # panel kaybolduysa
```

**FreeBSD'de** (systemd yok) aynısı:

```sh
~/.local/bin/session status                  # hangi servis çalışıyor, hangisi failed
~/.local/bin/session log waybar              # bir servisin günlüğü
~/.local/bin/session restart waybar          # panel kaybolduysa
tail -n 50 ~/.local/state/niri-session/niri.log   # niri'nin kendisi
```

**`Alt+Space` arama yerine fuzzel'i açıyorsa** arama servisi çalışmıyor demektir:
`~/.local/bin/session restart launcher`, olmazsa yukarıdaki günlüğe bak.

**Arama penceresi açılıp hemen kapanıyorsa** neden kapandığını günlüğe yazdır:
`systemctl --user set-environment LAUNCHER_DEBUG=1 && systemctl --user restart launcher`, sorunu
tekrarla, `journalctl --user -u launcher -n 30`'a bak ("hide: escape", "hide: click outside"…).
Her kapanıştan sonra "unmap: keyboard released" gelmeli; "unmap: timeout" görürsen niri klavye
odağını geri almamış demektir. Yazdığın ve kopyaladığın metin günlüğe girmez. Bitince
`systemctl --user unset-environment LAUNCHER_DEBUG && systemctl --user restart launcher`.

**Pencereler garip davranıyorsa:** `Super+T` ile FREE'ye geç ya da
`systemctl --user stop layout-mode` ile servisi bu oturum için kapat. niri o zaman kendi
bildiği gibi çalışır.

**4. Renkler karıştı:** `theme preset sakura`.

**5. Bir değişikliği geri al (git):**

```bash
cd ~/dotfiles
git status                      # ne değişmiş
git diff                        # nasıl değişmiş
git checkout -- <dosya>         # commit'lenmemiş değişikliği at
git log --oneline               # geçmiş
git revert <commit>             # bir commit'i geri alan yeni commit
./install.sh                    # dosya eklendi/silindiyse bağlantıları yenile
```

Aşamalar ayrı commit'ler hâlinde duruyor. Örneğin `git log --oneline` ile Aşama 3'ün
commit'ini bulup o andaki dosyayı görebilirsin: `git show <commit>:niri/.config/niri/binds.kdl`.

**6. niri oturumu hiç açılmıyor:** FreeBSD'de metin konsolunda `~/.local/bin/niri-start`
çalıştır: eksik olanı söyler, niri hatayla kapanırsa günlüğün son satırlarını basar.
Fedora'da giriş ekranında **Plasma**'yı (ya da **GNOME**'u) seçip eski masaüstüne gir; o
bundan etkilenmez. Sonra terminalde `~/dotfiles/check.sh` ve `journalctl --user -b -1 -u niri` (bir önceki açılışın
günlüğü). Grafik arayüz hiç gelmezse `Ctrl+Alt+F3` ile metin konsoluna geçebilirsin.

**7. Brave'de oturumlar kapanmış:** `~/.var/app/com.brave.Browser/config/brave-flags.conf`
dosyasında `--password-store=kwallet6` olmalı. `./install.sh` bu dosyayı yeniden yazar
(yalnızca KWallet kullanılıyorsa; GNOME'da Brave zaten gnome-keyring'i kullanır).

**8. Her şey çok büyük ya da çok küçük, klavye yanlış:** `~/.config/niri/local.kdl`
(bkz. [local.kdl](#bu-bilgisayara-özel-ayarlar-localkdl)).

---

## Her şeyi tamamen kaldırmak

Plasma oturumundayken (FreeBSD'de metin konsolunda) yap.

```bash
# 1) Bağlantılar, niri servis kayıtları, autostart girdileri, üretilmiş tema dosyaları,
#    Brave flags kopyası (yalnızca bizimkiyse)
~/dotfiles/install.sh uninstall
#    Senin dosyaların silinmez: bu bilgisayara özel ayarlar ve (varsa) kurulumda yedeğe
#    taşınanlar. İstersen:
rm -f ~/.config/niri/local.kdl
ls ~/.local/state/dotfiles-backup/     # eski dosyaların; geri koymak istersen buradan

# 2) wallust ve önbelleği (FreeBSD'de paket: 4. adımda)
cargo uninstall wallust
rm -rf ~/.cache/wallust

# 3) Font
rm -rf ~/.local/share/fonts/DepartureMono ~/.local/share/fonts/CozetteVector \
    ~/.local/share/fonts/Monocraft ~/.local/share/fonts/MonaspaceNeon && fc-cache -f

# 4) Paketler (sudo). stow ve cargo'yu başka işler için kullanıyorsan listeden çıkar.
sudo dnf remove niri xwayland-satellite foot alacritty stow brightnessctl playerctl \
    waybar fuzzel SwayNotificationCenter mako swaylock swayidle swaybg \
    jetbrains-mono-fonts ibm-plex-mono-fonts source-foundry-hack-fonts \
    network-manager-applet pavucontrol blueman qalculate
#    (1b'de kurduysan: mate-polkit; portal ve python paketlerini başka programlar da kullanır)
#    FreeBSD (root olarak): pkg delete niri xwayland-satellite waybar fuzzel swaync mako \
#        swaylock swayidle swaybg foot alacritty wallust departure-mono monaspace && pkg autoremove
#    seatd/dbus/grafik sürücüsü ayarlarını başka masaüstleri de kullanır; istersen: sysrc -x seatd_enable

# 5) Repo
rm -rf ~/dotfiles
```

niri paketi kaldırılınca giriş ekranındaki **Niri** oturumu da kaybolur. KDE/GNOME, giriş
ekranı ve kabuk ayarları baştan beri değiştirilmediği için geri alınacak başka bir şey yok.

---

## Notlar

- **KDE'yi etkileyebilecek tek dosyalar** ve neden etkilemedikleri:
  - `~/.config/autostart/nm-applet.desktop`, `blueman.desktop`: İkisinde de `OnlyShowIn=niri;` var. blueman paketi kendi autostart'ıyla KDE'de de başlıyordu; bu dosya onu yalnızca niri'yle sınırlıyor. Yani KDE'yi kurulumdan önceki hâlinde tutuyor.
  - `swaync.service.d/niri-only.conf` ve `mako.service.d/niri-only.conf`: swaync ve mako
    paketleri, bildirim gönderilince D-Bus üzerinden kendiliğinden başlayabilecek şekilde geliyor.
    Bu dosyalar KDE'de ikisinin de tetiklenip Plasma'nın bildirimlerinin yerine geçmesini
    engelliyor. Bu yüzden kullanıcı düzeyinde bir D-Bus geçersiz kılması **eklenmedi**: o,
    Plasma'nın kendi bildirim servis dosyasını da gölgelerdi.
  - `brave-flags.conf`: Brave KDE'de zaten KWallet 6'yı seçiyordu. Bu dosya aynı seçimi niri'de de sabitliyor, KDE'de davranış değişmiyor.
  - `app-…@autostart.service.d/not-in-niri.conf` (üç tane): KDE'nin de kullandığı autostart
    girdilerine `ConditionEnvironment=!XDG_CURRENT_DESKTOP=niri` koşulu ekliyor. KDE'de koşul
    sağlandığı için orada eskisi gibi başlıyorlar; yalnızca niri'de başlamıyorlar:
    - **Cisco Secure Client**: niri'de gerektiğinde aramadan açılır (`Alt+Space` → "Cisco").
    - **Xwayland Video Bridge**: yalnızca KWin için gerekli; niri'de boş bir pencere açıyordu.
    - **imsettings-start**: giriş yöntemini IBus'a geçiriyor ve "ibus start" uyarısı veriyordu.
- **Başka bir autostart programını niri'de durdurmak:**
  1. Birim adını bul: `systemctl --user list-units --all 'app-*@autostart.service'`
  2. Aynı biçimde bir klasör aç:
     `systemd/.config/systemd/user/<birim-adı>.service.d/not-in-niri.conf`
     İçine yukarıdaki koşulu yaz. Addaki `\x2d` gibi kaçışlar aynen kalmalı.
  3. `./install.sh` çalıştır.
- **Chrome, Vivaldi, Chromium** da KWallet kullanıyor. niri'de bunları kullanacaksan aynı
  `--password-store=kwallet6` bayrağı gerekir; şu an yalnızca Brave ayarlı.
- **Sol üst köşe** niri'de genel bakışı açar. Kapatmak için `input.kdl`'deki `gestures`
  bloğunda hazır duran `hot-corners { off }` satırlarının başındaki `//` işaretlerini sil.
  İkinci bir `gestures` bloğu açma, aynı dosyada mevcut olanı kullan.
- **Güç tuşu** niri'de bilgisayarı kapatmaz, uyutur (niri varsayılanı).
- niri belgeleri: <https://github.com/niri-wm/niri/wiki>.
- **Lisans:** [MIT](LICENSE). Renk presetleri adlarını taşıdıkları açık kaynak temalardan
  (Catppuccin, Rosé Pine, Gruvbox, Nord, Tokyo Night, Kanagawa, Everforest) alınan renklerle
  yazıldı; Departure Mono fontu SIL OFL 1.1 ile ayrı indirilir, repoda yok.
