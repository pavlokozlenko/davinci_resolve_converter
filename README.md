# davinci_resolve_converter
Скрипт-помічник для конвертування файлів (імпорт/експорт) для DaVinci Resolve

Цей скрипт дозволяє конвертувати ваші відео для DaVinci Resolve Free (Linux)

Для імпорту в DaVinci є наступні кодеки



# Інсталяція Kdialog

Для діалогового меню використовується [kdialog](https://github.com/KDE/kdialog), його можна встановити в усіх дистрибутивах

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
# Інсталювання та використання davinci_script.sh
Логіка роботи скрипта банальна, використовується bash, kdialog для вибору файлу і кодека через if/else.
В репозиторії є файл [davinci_script.sh}(davinci_script.sh), його можете завантажити або скопіювати вміст.
### Робимо скрипт виконавчим
```bash
chmod +x davinci_script.sh
```
### Запускаємо скрипт 
```bash
./davinci_script.sh
```
