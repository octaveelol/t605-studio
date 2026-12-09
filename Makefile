.PHONY: deb
deb:
	rm -rf dist/package
	mkdir -p dist/package/usr/share/doc/t605-studio
	cp -a DEBIAN usr dist/package/
	rm -rf dist/package/usr/bin/__pycache__
	cp LICENSE dist/package/usr/share/doc/t605-studio/copyright
	dpkg-deb --root-owner-group --build dist/package dist/

.PHONY: portable
portable:
	mkdir -p dist
	tar -czf dist/studio-t605-linux.tar.gz --exclude='__pycache__' --exclude='*.pyc' --transform 's,^,studio-t605-linux/,' usr install.sh LICENSE INSTALL.md

.PHONY: check
check:
	python3 -m py_compile usr/bin/t605-studio
	dpkg-deb --root-owner-group --build dist/package dist/t605-studio_2.0.0_all.deb
