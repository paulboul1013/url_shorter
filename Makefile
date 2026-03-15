CC=gcc # compiler setting

CFLAGS=-Wall -Wextra -std=c11 -O2 # compiler flag

SRC_DIR=src
BUILD_DIR=build

# wildcard : find out src/ *.c files
SRCS=$(wildcard $(SRC_DIR)/*.c)

# patsubst : make src/xxx.c replace into build/xxx.o
OBJS=$(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SRCS))
TARGET=url_shorter

# default target: compile whole project
all: $(BUILD_DIR) $(TARGET)

# link all .o files，generate final executable file
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

# compile single .c file into .o file
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

# make sure build directory exists
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# clean compile files
clean:
	rm -rf $(BUILD_DIR) $(TARGET)

test: $(BUILD_DIR) test_shortcode

test_shortcode: $(BUILD_DIR)/shortcode.o
	$(CC) $(CFLAGS) -o $(BUILD_DIR)/test_shortcode tests/test_shortcode.c $(BUILD_DIR)/shortcode.o
	$(BUILD_DIR)/test_shortcode

# delcare these are not file names
.PHONY: all clean test test_shortcode