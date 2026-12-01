CC      := cc
CFLAGS  := -Wall -Wextra -Werror -std=c99 -g -MMD -MP
LDFLAGS :=

TARGET  := c-shell
SRCS    := main.c shell.c parser.c execute.c commands.c defs.c
OBJS    := $(SRCS:.c=.o)
DEPS    := $(OBJS:.o=.d)

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

-include $(DEPS)

clean:
	rm -f $(OBJS) $(DEPS)

fclean: clean
	rm -f $(TARGET)

re: fclean all

.PHONY: all clean fclean re
