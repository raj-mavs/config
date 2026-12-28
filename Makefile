.PHONY: all help bashrc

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

define copy_echo
	@cp $(1) $(2)
	@echo -e "$(call COLOR_LINE,$(YELLOW),$(notdir $(1))$(GREEN) loaded from $(call COLOR_LINE,$(MAGNETA),$(1)))"

endef

define make_cmd_help
	@echo -ne "$(call COLOR_LINE,$(YELLOW),$(1))"
	@echo -e "$(call COLOR_LINE,$(CYAN),$(2))"
endef

# Input directory
BASHRC = $(HOME)/.bashrc
BASH_ALIASES = $(HOME)/.bash_aliases
BASH_FUNCTIONS = $(HOME)/.bash_functions
BASH_SCRIPTS := $(BASHRC) $(BASH_ALIASES) $(BASH_FUNCTIONS)

REM = $(HOME)/.config/remind

# Output directory
BASH_DIR = bash
BACKUP_DIR = system-packages
REM_DIR = remind

.DEFAULT-GOAL: help

help:
	@echo -e "$(call COLOR_LINE,$(GREEN),Makefile Help)"
	@$(call make_cmd_help,    init                   ,Initialize the folder(s) required)
	@$(call make_cmd_help,    bashrc                 ,Load the .bashrc$(COMMA) .bash_aliases$(COMMA) .bash_functions from the $(call COLOR_LINE,$(MAGNETA),$(HOME)))
	@$(call make_cmd_help,    rem                    ,Load the .rem scripts from the $(call COLOR_LINE,$(MAGNETA),$(REM)))
	@$(call make_cmd_help,    package-update         ,Update the system packages)
	@$(call make_cmd_help,    git                    ,Perform git commands)
	@$(call make_cmd_help,    all                    ,Does all the above)

all: init bashrc rem package-update

init:
	@mkdir -p $(BACKUP_DIR)
	@mkdir -p $(REM_DIR)
	@mkdir -p $(BASH_DIR)

bashrc:
	@$(foreach script,$(BASH_SCRIPTS),$(call copy_echo,$(script),$(BASH_DIR)))

rem:
	@cp $(REM)/*.rem $(REM_DIR)
	@echo -e "$(call COLOR_LINE,$(GREEN),$(call COLOR_LINE,$(YELLOW),all rem scripts)$(GREEN) loaded from $(call COLOR_LINE,$(MAGNETA),$(REM)))"

package-update:
	@pacman -Qen > $(BACKUP_DIR)/requirements.txt
	@pacman -Qem > $(BACKUP_DIR)/aur_requirements.txt || true
	@echo -e "$(call COLOR_LINE,$(GREEN),$(call COLOR_LINE,$(YELLOW),Package lists)$(GREEN) successfully updated in $(call COLOR_LINE,$(MAGNETA),$(BACKUP_DIR)))"

git: git-add git-commit git-push

git-add:
	git add .

git-commit:
	git commit -m "$(shell date +%c)"

git-push:
	git push
