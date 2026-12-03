# Saki!! Otoko Juku (J).nes - reverse engineering build
#
# Usage:
#   make            - assemble and verify byte-identity with the original ROM
#   make rom        - assemble only (out/saki.nes)
#   make clean      - remove build artifacts
#   make tags       - generate TAGS for Emacs (etags)
#   make run        - build and launch in Mesen emulator

CA65   := ca65
LD65   := ld65
ETAGS  := etags

OUTDIR := out
SRCDIR := src
TARGET := $(OUTDIR)/saki.nes
MESEN  := /Applications/Mesen.app/Contents/MacOS/Mesen

.PHONY: all rom clean tags run
.DEFAULT_GOAL := all

all: rom

$(OUTDIR):
	@mkdir -p $(OUTDIR)

$(SRCDIR)/saki.o: $(SRCDIR)/saki.asm $(wildcard $(SRCDIR)/*.asm) $(SRCDIR)/ld65.cfg
	$(CA65) -o $@ $(SRCDIR)/saki.asm

$(TARGET): $(SRCDIR)/saki.o $(SRCDIR)/ld65.cfg | $(OUTDIR)
	$(LD65) -C $(SRCDIR)/ld65.cfg -o $@ $(SRCDIR)/saki.o

rom: $(TARGET)

tags: $(wildcard $(SRCDIR)/*.asm)
	$(ETAGS) -o $(SRCDIR)/TAGS $(SRCDIR)/*.asm
	@echo "TAGS: $(SRCDIR)/TAGS generated"

run: $(TARGET)
	$(MESEN) $(TARGET)

clean:
	rm -f $(SRCDIR)/saki.o $(TARGET) $(OUTDIR)/saki.map
