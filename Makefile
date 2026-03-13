CC = gcc
CFLAGS = -Wall -Wextra -std=c11 -O2
LDFLAGS = -lm

TARGET = url_shorter

SRCDIR = src
BUILDDIR = build
DATADIR = data

# 來源檔案（排除 main.c，測試時不需要連結 main）
SRCS = $(wildcard $(SRCDIR)/*.c)
OBJS = $(patsubst $(SRCDIR)/%.c, $(BUILDDIR)/%.o, $(SRCS))

# 非 main 的 obj（給測試連結用）
LIB_SRCS = $(filter-out $(SRCDIR)/main.c, $(SRCS))
LIB_OBJS = $(patsubst $(SRCDIR)/%.c, $(BUILDDIR)/%.o, $(LIB_SRCS))

# 測試檔案 — 每個測試獨立編譯
TEST_SRCS = $(wildcard tests/test_*.c)
TEST_BINS = $(patsubst tests/test_%.c, $(BUILDDIR)/tests/test_%, $(TEST_SRCS))

.PHONY: all clean test run dirs

all: dirs $(TARGET)

dirs:
	@mkdir -p $(BUILDDIR) $(BUILDDIR)/tests $(DATADIR) bin

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $^ -o $@ $(LDFLAGS)

$(BUILDDIR)/%.o: $(SRCDIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

# 測試相關 — 每個 test_xxx.c 編譯為獨立執行檔
# 連結時使用 LIB_OBJS（不含 main.o，避免重複定義 main）
$(BUILDDIR)/tests/test_%: tests/test_%.c $(LIB_OBJS)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $< $(LIB_OBJS) -o $@ $(LDFLAGS)

# 逐一執行所有測試
test: dirs $(TEST_BINS)
	@echo ""
	@echo "=== 執行所有測試 ==="
	@pass=0; fail=0; \
	for t in $(TEST_BINS); do \
		echo ""; \
		echo "▶ Running $$t ..."; \
		if $$t; then \
			pass=$$((pass + 1)); \
		else \
			fail=$$((fail + 1)); \
			echo "❌ $$t FAILED"; \
		fi; \
	done; \
	echo ""; \
	echo "=== 結果：$$pass 通過, $$fail 失敗 ==="; \
	[ $$fail -eq 0 ]

run: all
	@./$(TARGET)

clean:
	rm -rf $(BUILDDIR) $(TARGET) bin