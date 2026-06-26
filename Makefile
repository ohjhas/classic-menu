CC = gcc
PLUGIN = classic-menu.so
SRC = classic-menu.c
PKGS = gtk+-3.0 lxpanel libfm-gtk3
LXPANEL_INCLUDE = $(shell pkg-config --variable=includedir lxpanel)
CFLAGS = -Wall -fPIC -shared $(shell pkg-config --cflags $(PKGS)) -I$(LXPANEL_INCLUDE)
LIBS = $(shell pkg-config --libs $(PKGS)) -lX11
PLUGINDIR = $(shell pkg-config --variable=pluginsdir lxpanel)

all: $(PLUGIN)

$(PLUGIN): $(SRC)
	$(CC) $(CFLAGS) -o $(PLUGIN) $(SRC) $(LIBS)

install: $(PLUGIN)
	install -d $(DESTDIR)$(PLUGINDIR)
	install -m 644 $(PLUGIN) $(DESTDIR)$(PLUGINDIR)/$(PLUGIN)

clean:
	rm -f $(PLUGIN)

.PHONY: all install clean
