.POSIX: # POSIX Makefile, use make,gmake,pdpmake,bmake
.SUFFIXES:
.PHONY: all clean install check

PROJECT    =segfault
VERSION    =1.0.0
TOOLCHAINS =noarch

PREFIX     =/usr/local
DESTDIR    =$(HOMEDRIVE)

CC         = $(TPREFIX)cc
CFLAGS     = -Wall -g3 -std=c99

EXE        =$(HOMEDRIVE:C:=.exe)
PROGS      =segfault$(EXE)

all: $(PROGS)
clean:
	rm -f $(PROGS)
install:
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 755 $(PROGS) $(DESTDIR)$(PREFIX)/bin
check:
segfault$(EXE): segfault.c
	$(CC) -o $@ segfault.c $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(LIBS)
## -- BLOCK:license --
install: install-license
install-license: README.md COPYING
	install -d $(DESTDIR)$(PREFIX)/share/doc/$(PROJECT)
	install -c -m 644 README.md COPYING $(DESTDIR)$(PREFIX)/share/doc/$(PROJECT)
## -- BLOCK:license --
