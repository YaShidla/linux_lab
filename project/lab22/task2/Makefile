CC      = gcc
CFLAGS  = -Wall -O0
TARGETS = execve1 execve2 newprog launch

# Отключаем встроенные правила make, чтобы объектные файлы
# строились только через наши стадии .c -> .i -> .s -> .o
MAKEFLAGS += -r

# Сохраняем промежуточные файлы препроцессора и ассемблера
.PRECIOUS: %.i %.s

all: $(TARGETS)

execve1: execve1.o
	$(CC) $(CFLAGS) -o $@ $^

execve2: execve2.o newprog
	$(CC) $(CFLAGS) -o $@ execve2.o

newprog: newprog.o
	$(CC) $(CFLAGS) -o $@ $^

launch: launch.o
	$(CC) $(CFLAGS) -o $@ $^

# Поэтапные правила: .c -> .i -> .s -> .o
%.i: %.c
	$(CC) $(CFLAGS) -E $< -o $@

%.s: %.i
	$(CC) $(CFLAGS) -S $< -o $@

%.o: %.s
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.i *.s *.o $(TARGETS)
