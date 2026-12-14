#!/bin/bash
CONVERTFILE_START=0
CONVERTFILE_CHOOSE_CODEC=0
CHOOSE_FILE=0
OUT_DIR=/home/$USER
CONVERTFILE_START=$(kdialog --menu "Оберіть дію" convert_for "Імпорт у DaVinci" convert_from "Експорт у звичайний кодек")

if [ $? -eq 0 ]; then
    case $CONVERTFILE_START in
        "convert_for")
            CONVERTFILE_START=1
            ;;
        "convert_from")
            CONVERTFILE_START=2
            ;;
    esac
else
    exit 0
fi

# Обираємо кодек у який будемо конвертувати відео для давінчі
if [ "$CONVERTFILE_START" -eq 1 ]; then

    CONVERTFILE_CHOOSE_CODEC=$(kdialog --menu "Оберіть кодек" \
        1 "ProRes 422" \
        2 "DNxHR SQ" \
        3 "DNxHR HQ" \
        4 "AV1 (libsvtav1, економія місця)")

    [ $? -ne 0 ] && exit 0
fi

# PRORES 422
if [ "$CONVERTFILE_START" -eq 1 ] && [ "$CONVERTFILE_CHOOSE_CODEC" -eq 1 ]; then

    CHOOSE_FILE=$(kdialog --getopenfilename . \
        "Відеоматеріал (*.mp4 *.webm *.mkv *.avi *.mov)")

    [ -z "$CHOOSE_FILE" ] && exit 0

    FILENAME=$(basename "$CHOOSE_FILE")
    CHECK_OUT_FILE="$OUT_DIR/${FILENAME%.*}_ProRes_422.mov"

    if [ -f "$CHECK_OUT_FILE" ]; then
        kdialog --yesno "Файл $CHECK_OUT_FILE вже існує. Бажаєте видалити його і продовжити?"

        if [ $? -eq 0 ]; then
            rm -f "$CHECK_OUT_FILE"
        else
            exit 0
        fi
    fi

    ffmpeg -i "$CHOOSE_FILE" \
    -c:v prores_ks -profile:v 3\
    -c:a pcm_s16le \
    -movflags +faststart "$OUT_DIR/${FILENAME%.*}_ProRes_422.mov"
    kdialog --msgbox "Перевірте файл $CHECK_OUT_FILE!"
fi

# DNXHR SQ
if [ "$CONVERTFILE_START" -eq 1 ] && [ "$CONVERTFILE_CHOOSE_CODEC" -eq 2 ]; then

    CHOOSE_FILE=$(kdialog --getopenfilename . \
        "Відеоматеріал (*.mp4 *.webm *.mkv *.avi *.mov)")

    [ -z "$CHOOSE_FILE" ] && exit 0

    FILENAME=$(basename "$CHOOSE_FILE")
    CHECK_OUT_FILE="$OUT_DIR/${FILENAME%.*}_DNxHR_SQ.mov"

    if [ -f "$CHECK_OUT_FILE" ]; then
        kdialog --yesno "Файл $CHECK_OUT_FILE вже існує. Бажаєте видалити його і продовжити?"

        if [ $? -eq 0 ]; then
            rm -f "$CHECK_OUT_FILE"
        else
            exit 0
        fi
    fi


    ffmpeg -i "$CHOOSE_FILE" \
    -c:v dnxhd -profile:v dnxhr_sq\
    -c:a pcm_s16le \
    -movflags +faststart "$OUT_DIR/${FILENAME%.*}_DNxHR_SQ.mov"
    kdialog --msgbox "Перевірте файл $CHECK_OUT_FILE!"
fi

# DNXHR HQ
if [ "$CONVERTFILE_START" -eq 1 ] && [ "$CONVERTFILE_CHOOSE_CODEC" -eq 3 ]; then

    CHOOSE_FILE=$(kdialog --getopenfilename . \
        "Відеоматеріал (*.mp4 *.webm *.mkv *.avi *.mov)")

    [ -z "$CHOOSE_FILE" ] && exit 0

    FILENAME=$(basename "$CHOOSE_FILE")
    CHECK_OUT_FILE="$OUT_DIR/${FILENAME%.*}_DNxHR_HQ.mov"

    if [ -f "$CHECK_OUT_FILE" ]; then
        kdialog --yesno "Файл $CHECK_OUT_FILE вже існує. Бажаєте видалити його і продовжити?"

        if [ $? -eq 0 ]; then
            rm -f "$CHECK_OUT_FILE"
        else
            exit 0
        fi
    fi

    ffmpeg -i "$CHOOSE_FILE" \
    -c:v dnxhd -profile:v dnxhr_hq\
    -c:a pcm_s16le \
    -movflags +faststart "$OUT_DIR/${FILENAME%.*}_DNxHR_HQ.mov"
    kdialog --msgbox "Перевірте файл $CHECK_OUT_FILE!"
fi

# AV1 (імпорт)
if [ "$CONVERTFILE_START" -eq 1 ] && [ "$CONVERTFILE_CHOOSE_CODEC" -eq 4 ]; then

    CHOOSE_FILE=$(kdialog --getopenfilename . \
        "Відеоматеріал (*.mp4 *.webm *.mkv *.avi *.mov)")

    [ -z "$CHOOSE_FILE" ] && exit 0

    FILENAME=$(basename "$CHOOSE_FILE")
    CHECK_OUT_FILE="$OUT_DIR/${FILENAME%.*}_AV1.mp4"

    if [ -f "$CHECK_OUT_FILE" ]; then
        kdialog --yesno "Файл $CHECK_OUT_FILE вже існує. Бажаєте видалити його і продовжити?"

        if [ $? -eq 0 ]; then
            rm -f "$CHECK_OUT_FILE"
        else
            exit 0
        fi
    fi


    ffmpeg -i "$CHOOSE_FILE" \
    -c:v libsvtav1 -crf 22 -preset 4\
    -c:a pcm_s16le \
    -movflags +faststart "$OUT_DIR/${FILENAME%.*}_AV1.mp4"
    kdialog --msgbox "Перевірте файл $CHECK_OUT_FILE!"
fi

# Обираємо кодек для експортованого файлу з давінчі

if [ "$CONVERTFILE_START" -eq 2 ]; then

    CONVERTFILE_CHOOSE_CODEC=$(kdialog --menu "Оберіть кодек" \
        1 "AV1 (libsvtav1)" \
        2 "H.264 (libx264)" \
        3 "H.265 (libx265)")

    [ $? -ne 0 ] && exit 0
fi

# AV1 експорт
if [ "$CONVERTFILE_START" -eq 2 ] && [ "$CONVERTFILE_CHOOSE_CODEC" -eq 1 ]; then

    CHOOSE_FILE=$(kdialog --getopenfilename . \
        "Відеоматеріал (*.mp4 *.webm *.mkv *.avi *.mov)")

    [ -z "$CHOOSE_FILE" ] && exit 0

    FILENAME=$(basename "$CHOOSE_FILE")
    CHECK_OUT_FILE="$OUT_DIR/${FILENAME%.*}_AV1.mp4"

    if [ -f "$CHECK_OUT_FILE" ]; then
        kdialog --yesno "Файл $CHECK_OUT_FILE вже існує. Бажаєте видалити його і продовжити?"

        if [ $? -eq 0 ]; then
            rm -f "$CHECK_OUT_FILE"
        else
            exit 0
        fi
    fi

    ffmpeg -i "$CHOOSE_FILE" \
    -c:v libsvtav1 -crf 22 -preset 4\
    -c:a aac -b:a 320k \
    -movflags +faststart "$OUT_DIR/${FILENAME%.*}_AV1.mp4"
    kdialog --msgbox "Перевірте файл $CHECK_OUT_FILE!"
fi

# H.264
if [ "$CONVERTFILE_START" -eq 2 ] && [ "$CONVERTFILE_CHOOSE_CODEC" -eq 2 ]; then

    CHOOSE_FILE=$(kdialog --getopenfilename . \
        "Відеоматеріал (*.mp4 *.webm *.mkv *.avi *.mov)")

    [ -z "$CHOOSE_FILE" ] && exit 0

    FILENAME=$(basename "$CHOOSE_FILE")
    CHECK_OUT_FILE="$OUT_DIR/${FILENAME%.*}_H264.mp4"

    if [ -f "$CHECK_OUT_FILE" ]; then
        kdialog --yesno "Файл $CHECK_OUT_FILE вже існує. Бажаєте видалити його і продовжити?"

        if [ $? -eq 0 ]; then
            rm -f "$CHECK_OUT_FILE"
        else
            exit 0
        fi
    fi

    ffmpeg -i "$CHOOSE_FILE" \
	-c:v libx264 -preset slow -crf 18 \
	-c:a aac -b:a 320k \
	-movflags +faststart "$OUT_DIR/${FILENAME%.*}_H264.mp4"
    kdialog --msgbox "Перевірте файл $CHECK_OUT_FILE!"
fi

# H.265
if [ "$CONVERTFILE_START" -eq 2 ] && [ "$CONVERTFILE_CHOOSE_CODEC" -eq 3 ]; then

    CHOOSE_FILE=$(kdialog --getopenfilename . \
        "Відеоматеріал (*.mp4 *.webm *.mkv *.avi *.mov)")

    [ -z "$CHOOSE_FILE" ] && exit 0

    FILENAME=$(basename "$CHOOSE_FILE")
    CHECK_OUT_FILE="$OUT_DIR/${FILENAME%.*}_H265.mp4"

    if [ -f "$CHECK_OUT_FILE" ]; then
        kdialog --yesno "Файл $CHECK_OUT_FILE вже існує. Бажаєте видалити його і продовжити?"

        if [ $? -eq 0 ]; then
            rm -f "$CHECK_OUT_FILE"
        else
            exit 0
        fi
    fi

    ffmpeg -i "$CHOOSE_FILE" \
	-c:v libx265 -preset slow -crf 20 \
	-tag:v hvc1 \
	-c:a aac -b:a 320k \
	-movflags +faststart "$OUT_DIR/${FILENAME%.*}_H265.mp4"
    kdialog --msgbox "Перевірте файл $CHECK_OUT_FILE!"
fi
echo CONVERTFILE_START=$CONVERTFILE_START
echo CONVERTFILE_CHOOSE_CODEC=$CONVERTFILE_CHOOSE_CODEC
echo CHOOSE_FILE=$CHOOSE_FILE

#author pavlokozlenko https://github.com/pavlokozlenko
