.PHONY: deb
deb:
	mkdir -p dist/package/usr/share/doc/t605-studio
	cp -a DEBIAN usr dist/package/
	cp LICENSE dist/package/usr/share/doc/t605-studio/copyright
	dpkg-deb --root-owner-group --build dist/package dist/
