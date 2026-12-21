#!/bin/sh

/bin/sh ./detect-os.sh

: "${PLUGIN_DIR:=/opt/khaos-bot/plugins}"



if [ -d "${PLUGIN_DIR}" ]; then
    mkdir -p /app/bot/plugins
    find "${PLUGIN_DIR}" -maxdepth 1 -name "*.py" -exec cp {} /app/bot/plugins/ +


    if [ -f "${PLUGIN_DIR}/packages.txt" ]; then
        PACKAGE_LIST=`cat ${PLUGIN_DIR}/packages.txt | tr -s '\n' ' ' || echo ""`

        if [ -n "${PACKAGE_LIST}" ]; then
            sh /app/startup/package-install.sh $PACKAGE_LIST
        fi
    fi
fi





if [ -f "${PLUGIN_DIR}/requirements.txt" ]; then
    pip3 install -r "${PLUGIN_DIR}/requirements.txt"
else
    touch "${PLUGIN_DIR}/requirements.txt"
fi

python3 /app/main.py
