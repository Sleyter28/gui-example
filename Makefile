# Makefile for building hello_gtkmm

CXX = g++
CXXFLAGS = -Wall -g $(shell pkg-config --cflags gtkmm-4.0)
LDFLAGS = $(shell pkg-config --libs gtkmm-4.0)
TARGET = hello_gtkmm
SOURCES = helloworld.cc main.cc
OBJECTS = $(SOURCES:.cc=.o)

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.cc
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJECTS) $(TARGET)

run: all
	@echo "Running $(TARGET)..."
	@./$(TARGET)

.PHONY: all clean
