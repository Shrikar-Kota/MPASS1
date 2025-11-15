CFLAGS = -O2 -g -std=gnu99 -Wall
LDFLAGS = -lpthread

programs = test-spinlock-xchg test-spinlock-pthread test-spinlock-cmpxchg
all: $(programs)

test-spinlock-xchg: test-spinlock.c
	$(CC) $(CFLAGS) -DXCHG $^ -o $@ $(LDFLAGS)

test-spinlock-pthread: test-spinlock.c
	$(CC) $(CFLAGS) -DPTHREAD $^ -o $@ $(LDFLAGS)

test-spinlock-cmpxchg: test-spinlock.c
	$(CC) $(CFLAGS) -DCMPXCHG $^ -o $@ $(LDFLAGS)

%:%.c
	$(CC) $(CFLAGS) $< -o $@

clean:
	-rm -f *.o
	-rm -f $(programs)
