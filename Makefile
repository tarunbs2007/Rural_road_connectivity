CC = gcc
CFLAGS = -Wall -Wextra -std=c99

rural_roads: src/rural_roads.c
	$(CC) $(CFLAGS) -o $@ $<

run: rural_roads
	./rural_roads

clean:
	rm -f rural_roads
