# This repo's own checks; an app never calls them. The Flutter version is flutter/.fvmrc's, from fvm when it is there.
VERSION := $(shell sed -n 's/.*"flutter": *"\(.*\)".*/\1/p' flutter/.fvmrc)
FLUTTER ?= $(firstword $(wildcard $(HOME)/fvm/versions/$(VERSION)/bin/flutter) flutter)
GALLERY := flutter/packages/system_design_gallery

.PHONY: help test docs goldens gallery

help:
	@echo "make test      analyze and test every package, check the docs"
	@echo "make goldens   redraw the approved images"
	@echo "make gallery   run the gallery on a device (DEVICE=<id>)"

test: docs
	@FLUTTER="$(FLUTTER)" bash tests/packages_test.sh

docs:
	@bash tests/docs_test.sh

goldens:
	cd $(GALLERY) && $(FLUTTER) pub get && $(FLUTTER) test --update-goldens

gallery:
	cd $(GALLERY) && { [ -d ios ] || $(FLUTTER) create --platforms=ios,android . ; } && $(FLUTTER) run $(if $(DEVICE),-d $(DEVICE))
