PREFIX ?= /usr/local

siri-say: main.swift
	swiftc -O -o $@ main.swift

universal: main.swift
	swiftc -O -target arm64-apple-macos13 -o siri-say-arm64 main.swift
	swiftc -O -target x86_64-apple-macos13 -o siri-say-x86_64 main.swift
	lipo -create -output siri-say siri-say-arm64 siri-say-x86_64
	rm -f siri-say-arm64 siri-say-x86_64

install: siri-say
	install -m 755 siri-say $(PREFIX)/bin/siri-say

clean:
	rm -f siri-say siri-say-arm64 siri-say-x86_64

.PHONY: universal install clean
