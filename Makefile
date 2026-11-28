CXX = g++
CXXFLAGS = -Wall -Wextra -Wpedantic -Werror
SRCS = $(wildcard *.cpp)

main:
	$(CXX) $(CXXFLAGS) $(SRCS) -o main

clean:
	rm -f main