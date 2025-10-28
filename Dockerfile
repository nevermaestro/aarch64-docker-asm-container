FROM alpine:latest AS build
WORKDIR /usr/bin
COPY program.s ./
RUN apk add gcc-aarch64-none-elf
RUN aarch64-none-elf-as program.s -o program.o
RUN aarch64-none-elf-ld program.o -o program
FROM scratch AS run
COPY --from=build /usr/bin/program /bin/program
ENTRYPOINT ["/bin/program"]