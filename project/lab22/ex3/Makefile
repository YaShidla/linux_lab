CC     = gcc
CFLAGS = -Wall -O0

PROGS = execvels execlls execlels execlpls execvls execvpls

all: $(PROGS)

%: %.o
	$(CC) $(CFLAGS) -o $@ $^

clean:
	rm -f *.o $(PROGS)
