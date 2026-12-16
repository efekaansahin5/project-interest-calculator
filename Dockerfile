FROM gcc:13 AS build
COPY interest.c .
RUN gcc -Wall -static -o /interest interest.c

FROM alpine:3.20
COPY --from=build /interest /interest
ENTRYPOINT ["/interest"]
