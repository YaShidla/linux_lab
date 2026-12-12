CC      = gcc
CFLAGS  = -Wall -O0

PROGS = execve1 execve2 newprog execve3 forkexec1 forkexec2

all: $(PROGS)

execve1: execve1.o
	$(CC) $(CFLAGS) -o $@ $^

execve2: execve2.o
	$(CC) $(CFLAGS) -o $@ $^

newprog: newprog.o
	$(CC) $(CFLAGS) -o $@ $^

execve3: execve3.o
	$(CC) $(CFLAGS) -o $@ $^

forkexec1: forkexec1.o
	$(CC) $(CFLAGS) -o $@ $^

forkexec2: forkexec2.o
	$(CC) $(CFLAGS) -o $@ $^

clean:
	rm -f *.o $(PROGS)
