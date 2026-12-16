#!/bin/sh
CMD="${CMD:-docker run --rm interest:1.0}"
failed=0

check() {
    output=$($CMD $1)
    if echo "$output" | grep -qF "$2"; then
        echo "PASS: $1"
    else
        echo "FAIL: $1 -> $output"
        failed=1
    fi
}

check "1000 10 8 3" "Money after 10 years: 2158.92"
check "1000 10 8 3" "Value in today's money: 1606.44"
check "500 0 8 3" "Money after 0 years: 500.00"
check "100 1 10 0" "Value in today's money: 110.00"
check "100 1 0 25" "Value in today's money: 80.00"
check "abc 10 8 3" "Error: invalid input"
check "-5 10 8 3" "Error: invalid input"
check "100 2.5 8 3" "Error: invalid input"
check "100 10" "Usage:"

exit $failed
