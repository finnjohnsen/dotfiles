
update:
	stow .
	if [ -d "/mnt/c/Users/finn" ]; then make update-wsl; fi

update-wsl:
	cp .config/opencode/opencode.jsonc /mnt/c/Users/finn/.config/opencode/
	cp -r .dsh /mnt/c/Users/finn/.dsh
	rsync -r --exclude node_modules .config/ /mnt/c/Users/finn/.config/

purge:
	stow -D .

u: update

run: u
