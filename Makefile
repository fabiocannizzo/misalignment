.PHONY: all clean mkdir

.SUFFIXES:

CXX := x86_64-w64-mingw32-g++

DIR := $(CXX)-$(shell $(CXX) -dumpversion)

all: $(DIR)/demo.exe $(DIR)/demo.asm

$(DIR)/%.o: %.cpp Makefile | mkdir
	$(CXX) -c -march=haswell -O3 -g $< -o $@

$(DIR)/%.exe: $(DIR)/%.o Makefile
	$(CXX) -O1 $< -o $@

$(DIR)/%.asm: $(DIR)/%.o
	objdump -d -M intel -C $< > $@

mkdir:
	mkdir -p $(DIR)

clean:
	rm -f $(DIR)
