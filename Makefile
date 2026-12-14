.PHONY: all help

SHELL := /bin/sh

# Colors
RESET = \e[0m
RED = \e[31m
GREEN = \e[32m
YELLOW = \e[33m
CYAN = \e[36m
MAGNETA = \e[35m

COLOR_LINE = $(1)$(2)$(RESET)
COMMA := ,

# Input directory
BASHRC = $(HOME)/.bashrc
BASH_ALIASES = $(HOME)/.bash_aliases
BASH_FUNCTIONS = $(HOME)/.bash_functions
REM = $(HOME)/.config/remind

# Output directory
BASH_DIR = bash
BACKUP_DIR = system-packages
REM_DIR = remind

.DEFAULT-GOAL: help

help:
	@echo -e "$(call COLOR_LINE,$(YELLOW),Makefile Help)"
	@echo -e "$(call COLOR_LINE,$(CYAN),    init                   Initialize the folder(s) required)"
	@echo -e "$(call COLOR_LINE,$(CYAN),    bashrc                 Load the .bashrc$(COMMA) .bash_aliases and .bash_functions from the $(call COLOR_LINE,$(MAGNETA),$(HOME)))"
	@echo -e "$(call COLOR_LINE,$(CYAN),    rem                    Load the .rem scrips from the $(call COLOR_LINE,$(MAGNETA),$(REM)))"
	@echo -e "$(call COLOR_LINE,$(CYAN),    package-update         Update the system packages)"
	@echo -e "$(call COLOR_LINE,$(CYAN),    all                    Does all the above)"

all: init bashrc rem package-update

init:
	@mkdir -p $(BACKUP_DIR)
	@mkdir -p $(REM_DIR)
	@mkdir -p $(BASH_DIR)

bashrc:
	@cp $(BASHRC) $(BASH_DIR)
	@echo -e "$(call COLOR_LINE,$(GREEN),.bashrc loaded from $(call COLOR_LINE,$(YELLOW),$(BASHRC)))"
	@cp $(BASH_ALIASES) $(BASH_DIR)
	@echo -e "$(call COLOR_LINE,$(GREEN),.bash_aliases loaded from $(call COLOR_LINE,$(YELLOW),$(BASH_ALIASES)))"
	@cp $(BASH_FUNCTIONS) $(BASH_DIR)
	@echo -e "$(call COLOR_LINE,$(GREEN),.bash_functions loaded from $(call COLOR_LINE,$(YELLOW),$(BASH_FUNCTIONS)))"

rem:
	@cp $(REM)/*.rem $(REM_DIR)
	@echo -e "$(call COLOR_LINE,$(GREEN),all .rem scripted loaded from $(call COLOR_LINE,$(YELLOW),$(REM)))"

package-update:
	@pacman -Qen > $(BACKUP_DIR)/requirements.txt
	@pacman -Qem > $(BACKUP_DIR)/aur_requirements.txt || true
	@echo -e "$(call COLOR_LINE,$(GREEN),Package lists successfully updated in $(call COLOR_LINE,$(YELLOW),$(BACKUP_DIR)))"
