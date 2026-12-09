.PHONY: deb
deb:
	mkdir -p dist/package/usr/share/doc/t605-studio
	cp -a DEBIAN usr dist/package/
	cp LICENSE dist/package/usr/share/doc/t605-studio/copyright
	dpkg-deb --root-owner-group --build dist/package dist/

.PHONY: portable
portable:
	mkdir -p dist
	tar -czf dist/studio-t605-linux.tar.gz --transform 's,^,studio-t605-linux/,' usr install.sh LICENSE INSTALL.md
