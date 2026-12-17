# Compound Interest and Inflation Calculator

This program shows how much money you have after some years with compound
interest, and what that money is worth in today's prices.

## Why I chose this topic
I am very interested in investments and I wanted to see if savings really grow when prices also go up.

## How it works
Every year:
- money = money * (1 + rate / 100)
- prices = prices * (1 + inflation / 100)

Real value = money / prices. Rates are assumed to stay the same every year.

## Input
`money years rate inflation`
- money: 0 to 1000000000
- years: whole number, 0 to 100
- rate and inflation: 0 to 100 (percent)

## Files
| File | Purpose |
|---|---|
| interest.c | Calculation |
| Dockerfile | Builds a small image |
| Job.yaml | Runs the calculation once |
| CronJob.yaml | Runs it every 10 minutes |
| test.sh | Tests the program |
| server.py, index.html | Website |
| test-web.sh | Tests the website |
| .github/workflows | Automatic tests on GitHub |

## Docker
    docker build -t interest:1.0 .
    docker run --rm interest:1.0 1000 10 8 3
    sh test.sh

## Kubernetes (minikube)
    minikube start
    minikube image load interest:1.0
    kubectl apply -f Job.yaml
    kubectl logs job/interest-job
    kubectl apply -f CronJob.yaml
    kubectl create job interest-manual --from=cronjob/interest-cron
    kubectl logs job/interest-manual

## Website
    python3 server.py
Open http://localhost:8000. In a second terminal run `sh test-web.sh`.
