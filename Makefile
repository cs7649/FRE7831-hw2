CC = g++
CFLAGS = -Wall -ggdb3 -lsqlite3 -std=c++11 

HW2: HW2.o Database.o
	$(CC) $(CFLAGS) -o HW2 HW2.o Database.o

HW2.o: Database.h HW2.cpp
	$(CC) $(CFLAGS) -c HW2.cpp

Database.o: Database.h Database.cpp
	$(CC) $(CFLAGS) -c Database.cpp
clean:
	rm -rf  HW2 *.o
