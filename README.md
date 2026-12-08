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
siri-say -v ?                     # list All voices
siri-say --siri -v ?              # list only Siri voices 
siri-say -v "Voice 4" -r 200 "Faster"
siri-say --personal "In my own voice"   # macOS 14+
siri-say -o out.m4a "Save to file"
echo "From stdin" | siri-say
```

`siri-say --help` for everything else.
