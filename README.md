# siri-say

`say`, but with Siri voices. macOS 13+.

## Install

Grab the binary from [Releases](https://github.com/alexc-vocovo/siri-say/releases), or:

```sh
make && make install
```

## Use

```sh
siri-say "Hello"
siri-say -v ?                     # list voices
siri-say -v Zoe -r 200 "Faster"
siri-say -o out.m4a "Save to file"
echo "From stdin" | siri-say
```

`siri-say --help` for everything else.
