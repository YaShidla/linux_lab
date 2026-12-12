CC     = gcc
CFLAGS = -Wall -O0

all: microservices

microservices: microservices.c
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -f microservices
