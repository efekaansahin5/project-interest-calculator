FROM public.ecr.aws/docker/library/gcc:13 AS build
COPY interest.c .
RUN gcc -Wall -static -o /interest interest.c

FROM public.ecr.aws/docker/library/alpine:3.20
COPY --from=build /interest /interest
ENTRYPOINT ["/interest"]
