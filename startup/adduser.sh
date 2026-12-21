#!/bin/sh

if command -v useradd >/dev/null 2>&1; then \
    groupadd -r -g "python" "python" && \
    useradd -r -u "python" -g "python" -M -s /sbin/nologin "python"; \
else \
    addgroup -S -g "python" "python" && \
    adduser -S -D -H -u "python" -G "python" -s /sbin/nologin "python"; \
fi