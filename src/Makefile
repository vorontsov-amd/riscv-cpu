SOURCES := $(wildcard *.v)
OUTPUT  := a.out

all: $(OUTPUT)

$(OUTPUT): $(SOURCES)
	iverilog -Wall -o $(OUTPUT) $(SOURCES)

clean:
	rm -f $(OUTPUT)
