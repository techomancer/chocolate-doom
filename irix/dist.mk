
DEST=/usr/games/chocolate-doom

dist: $(ALL_TARGETS)
	rm -rf dist
	mkdir -p dist$(DEST)
	mkdir -p dist/usr/lib/filetype/install
	mkdir -p dist/usr/lib/filetype/install/iconlib
	mkdir -p dist/tardist
	cp chocolate-doom dist$(DEST)
	strip dist$(DEST)/chocolate-doom
	tag 0x444F4F4D dist$(DEST)/chocolate-doom
	cp chocolate-hexen dist$(DEST)
	strip dist$(DEST)/chocolate-hexen
	tag 0x444F4F4D dist$(DEST)/chocolate-hexen
	cp chocolate-heretic dist$(DEST)
	strip dist$(DEST)/chocolate-heretic
	tag 0x444F4F4D dist$(DEST)/chocolate-heretic
	cp chocolate-setup dist$(DEST)
	strip dist$(DEST)/chocolate-setup
	tag 0x444F4F4D dist$(DEST)/chocolate-setup
	cp chocolate-doom.sh dist$(DEST)
	tag 0x444F4F4D dist$(DEST)/chocolate-doom.sh
	cp chocolate-doom2.sh dist$(DEST)
	tag 0x444F4F4D dist$(DEST)/chocolate-doom2.sh
	cp chocolate-tnt.sh dist$(DEST)
	tag 0x444F4F4D dist$(DEST)/chocolate-tnt.sh
	cp chocolate-plutonia.sh dist$(DEST)
	tag 0x444F4F4D dist$(DEST)/chocolate-plutonia.sh
	cp chocolate-heretic.sh dist$(DEST)
	tag 0x444F4F4D dist$(DEST)/chocolate-heretic.sh
	cp chocolate-hexen.sh dist$(DEST)
	tag 0x444F4F4D dist$(DEST)/chocolate-hexen.sh
	cp chocolate-setup.sh dist$(DEST)
	tag 0x444F4F4D dist$(DEST)/chocolate-setup.sh
	cp *.wad dist$(DEST)
	cp chocolate-doom.ftr dist/usr/lib/filetype/install
	cp chocolate-doom.fti dist/usr/lib/filetype/install/iconlib
	sort -k 5,6 chocolate-doom.idb -o dist/chocolate-doom.idb
	gendist -sbase dist -idb dist/chocolate-doom.idb -spec chocolate-doom.spec -dist dist/tardist -v
	cd dist/tardist && tar cvf ../../chocolate-doom-3.0.1.tardist *
