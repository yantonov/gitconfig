.PHONY: help help-all install

.DEFAULT_GOAL := help

SRC_DIR := $(CURDIR)/src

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
	ln -s "$(SRC_DIR)/.gitconfig" "$(HOME)/.gitconfig"
	ln -s "$(SRC_DIR)/.gitdelta" "$(HOME)/.gitdelta"
	ln -s "$(SRC_DIR)/.gitaliases" "$(HOME)/.gitaliases"
	ln -s "$(SRC_DIR)/.gitdifft" "$(HOME)/.gitdifft"

