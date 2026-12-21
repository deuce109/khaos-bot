#!/bin/sh

if command -v useradd >/dev/null 2>&1; then
    groupadd -r -g 1000 python
    useradd -r -u 1000 -g 1000 -M -s /sbin/nologin python
else
    addgroup -g 1000 -S python && adduser -u 1000 -S -D -G python python
fi