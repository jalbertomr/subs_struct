CC=gcc
CFLAGS=-g -Wall
SRC=src
OBJ=obj
SRCS=$(wildcard $(SRC)/*c)
OBJS=$(patsubst $(SRC)/%.c, $(OBJ)/%.o, $(SRCS))
BINDIR=bin
BIN=$(BINDIR)/main
SUBMITNAME=project.zip

all:$(BIN)
	@echo "rule " $@
	ls -l $(BIN)

$(BIN): $(OBJS)
	@echo "rule " $@
	$(CC) $(CFLAGS) $(OBJS) -o $@

obj/%.o:src/%.c
	@echo "rule " $@
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	@echo "rule " $@
	$(RM) -r $(BINDIR)/* $(OBJ)/* *.zip

release: CFLAGS=-Wall -O2 -DNDEBUG
release: clean all
	@echo "rule " $@
	@echo "Setting CFLAGS="$(CFLAGS)

check:
	@echo "rule " $@
	@echo $(SRCS)
	@echo $(OBJS)

submit:
	$(RM) $(SUBMITNAME)
	zip $(SUBMITNAME) $(BIN)