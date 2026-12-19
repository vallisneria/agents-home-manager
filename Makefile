.PHONY: build switch

build:
	home-manager build --flake "path:$(CURDIR)#hermes"

switch:
	home-manager switch --flake "path:$(CURDIR)#hermes"
