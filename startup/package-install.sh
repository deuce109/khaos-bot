#!/bin/sh

PLATFORM=`sh /app/startup/detect-os.sh`

case "$PLATFORM" in
    "debian")
        apt-get update
        apt-get install -y $@
        ;;

    "alpine")
        apk add python3 $@
        ;;
    *)
        echo "Unknown platform: ${PLATFORM}"
        exit 1
        ;;
esac