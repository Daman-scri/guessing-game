# Makefile for guessing game project

.PHONY: all clean

all: README.md

README.md:
	@echo "# Guessing Game - Unix Project" > README.md
	@echo "" >> README.md
	@echo "**Build date:** $$(date)" >> README.md
	@echo "" >> README.md
	@echo "**Number of lines in guessinggame.sh:** $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "An interactive game where the player must guess the number of files in the current directory." >> README.md

clean:
	rm -f README.md

test:
	bash guessinggame.sh
