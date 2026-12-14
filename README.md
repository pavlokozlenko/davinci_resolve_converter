# davinci_resolve_converter
## Зміст
- [Вступ. Для чого це?](#вступ-для-чого-це)
  - [Кодеки для імпорту](#для-імпорту-в-davinci-є-наступні-кодеки)
  - [Кодеки для експорту](#для-експорту-вже-прорендероного-відео-з-davinci-перекодування-у-стиснений-формат-є-наступні-кодеки)
- [Залежності](#залежності)
  - [Інсталяція Kdialog](#інсталяція-kdialog)
  - [Інсталяція FFmpeg](#інсталяція-ffmpeg)
- [Інсталювання та використання davinci_script.sh](#інсталювання-та-використання-davinci_scriptsh)
# Вступ. Для чого це?
Скрипт-помічник для конвертування файлів (імпорт/експорт) для DaVinci Resolve

Цей скрипт дозволяє конвертувати ваші відео для DaVinci Resolve Free (Linux)

### Для імпорту в DaVinci є наступні кодеки

- ProRes 422 (-c:v prores_ks -profile:v 3 -c:a pcm_s16le)
- DNxHR SQ (-c:v dnxhd -profile:v dnxhr_sq -c:a pcm_s16le)
- DNxHR HQ (-c:v dnxhd -profile:v dnxhr_hq -c:a pcm_s16le)
- AV1 libsvtav1 (-c:v libsvtav1 -crf 22 -preset 4 -c:a pcm_s16le)

### Для експорту вже прорендероного відео з DaVinci (перекодування у стиснений формат) є наступні кодеки

- AV1 libsvtav1 (-c:v libsvtav1 -crf 22 -preset 4 -c:a aac -b:a 320k)
- H.264 (-c:v libx264 -preset slow -crf 18 -c:a aac -b:a 320k)
- H.265 (-c:v libx265 -preset slow -crf 20 -tag:v hvc1 -c:a aac -b:a 320k)

Насамперед, AV1 може безпроблемо програватися в DaVinci Resolve Free, тож цей параметр існує якщо у вас обмежений дисковий простір, і ви не хочете використовувати проміжний формат. 

# Залежності
Для діалогового меню використовується [kdialog](https://github.com/KDE/kdialog), а FFmpeg використовується для перекодування відеоматеріалу

# Інсталяція Kdialog

### Для Debian/Ubuntu подібних
```bash
sudo apt install kdialog
```

### Для Arch Linux подібних

```bash
sudo pacman -S kdialog
```

### Для Fedora подібних

```bash
sudo dnf install kdialog
```
## Перевірка встановлення

```bash
kdialog --version
```
# Інсталяція FFmpeg

### Для Debian/Ubuntu подібних
```bash
sudo apt install ffmpeg
```

### Для Arch Linux подібних

```bash
sudo pacman -S ffmpeg
```

### Для Fedora подібних

```bash
sudo dnf install ffmpeg
```
## Перевірка встановлення

```bash
kdialog --version
```

# Інсталювання та використання davinci_script.sh
Логіка роботи скрипта банальна, використовується bash, kdialog для вибору файлу і кодека через if/else.
В репозиторії є файл [davinci_script.sh](davinci_script.sh), його можете завантажити або скопіювати вміст.
### Робимо скрипт виконавчим
```bash
chmod +x davinci_script.sh
```
### Запускаємо скрипт 
```bash
./davinci_script.sh
```
Обираємо кодек для потрібної дії і користуємося!
