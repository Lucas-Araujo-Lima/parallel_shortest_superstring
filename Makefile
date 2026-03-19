.PHONY = all clean bin

all : bin

bin : shsup

parallel: shortest_superstring_parallel.cc
	$(CXX) -std=c++11 -Wall -O3 -pg -fopenmp shortest_superstring_parallel.cc -o shsup_p

clean:
	rm -rf shsup

shsup: shortest_superstring.cc
	$(CXX) -std=c++11 -Wall -O3 -pg shortest_superstring.cc -o shsup

