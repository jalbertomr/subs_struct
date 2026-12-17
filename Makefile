CC=gcc
CFLAGS=-g -Wall
OBJS=obj/allocator.o obj/memtest.o
BIN= bin/main
SUBMITNAME=project5.zip

all:$(BIN)

bin/main: $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o bin/main

obj/%.o:src/%.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	$(RM) -r bin/* obj/*
