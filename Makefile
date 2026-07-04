CC      := cc
CFLAGS  := -std=c17 -Wall -Wextra -Iinclude
SRCDIR  := src
BUILDIR := build
TARGET  := $(BUILDIR)/ring

SRCS := $(wildcard $(SRCDIR)/*.c)
OBJS := $(patsubst $(SRCDIR)/%.c,$(BUILDIR)/%.o,$(SRCS))

.PHONY: all clean run

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $^ -o $@

$(BUILDIR)/%.o: $(SRCDIR)/%.c | $(BUILDIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILDIR):
	mkdir -p $(BUILDIR)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(BUILDIR)
