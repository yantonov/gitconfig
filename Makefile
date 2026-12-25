.PHONY: help help-all install

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  install - symlink tracked Git config files into HOME"
	@echo ""
	@echo "Run 'make help-all' for the full target list."

help-all:
	@echo "Public targets:"
	@echo "  install - symlink tracked Git config files into HOME"
	@echo ""
	@echo "All targets are public."

install:
	cd src && dot link

