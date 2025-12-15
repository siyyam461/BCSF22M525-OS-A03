# Simple Makefile for the base shell (Assignment 03)
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -Iinclude -g
SRCDIR = src
OBJDIR = obj
BINDIR = bin

SRCS = $(wildcard $(SRCDIR)/*.c)
OBJS = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(SRCS))

.PHONY: all clean run

all: $(BINDIR)/myshell

# link
$(BINDIR)/myshell: $(OBJS) | $(BINDIR)
	$(CC) $(CFLAGS) $(OBJS) -o $@

# compile .c -> .o
$(OBJDIR)/%.o: $(SRCDIR)/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

# create dirs
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

clean:
	rm -rf $(OBJDIR) $(BINDIR)

run: all
	@echo "Running myshell (type 'exit' to quit)..."
	$(BINDIR)/myshell

