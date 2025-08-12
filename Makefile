# OSRS RuneLite Quick Launcher Makefile (for UNIX systems only)
# Installs the osrs script to /usr/local/bin

PREFIX ?= /usr/local/bin
SCRIPT = osrs

.PHONY: all install uninstall

all:
	@echo "Run 'make install' to install $(SCRIPT) to $(PREFIX)"

install:
	@echo "Installing $(SCRIPT) to $(PREFIX)..."
	@sudo cp $(SCRIPT) $(PREFIX)/$(SCRIPT)
	@sudo chmod +x $(PREFIX)/$(SCRIPT)
	@echo "Installed successfully. You can now run '$(SCRIPT)' from anywhere."

uninstall:
	@echo "Removing $(PREFIX)/$(SCRIPT)..."
	@sudo rm -f $(PREFIX)/$(SCRIPT)
	@echo "Uninstalled."
