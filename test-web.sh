#!/bin/sh
URL="http://localhost:8000"
failed=0

check() {
    if curl -s "$URL$1" | grep -qF "$2"; then
        echo "PASS: $1"
    else
        echo "FAIL: $1"
        failed=1
    fi
}

check "/" "Interest and Inflation"
check "/calculate?money=1000&years=10&rate=8&inflation=3" "2158.92"
check "/calculate?money=abc&years=10&rate=8&inflation=3" "Error: invalid input"

exit $failed
