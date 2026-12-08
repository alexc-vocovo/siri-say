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

## Voices

> Menu names vary by macOS version, e.g. *Spoken Content* vs *Read & Speak*.

### Siri voices

1. **System Settings → Accessibility → Spoken Content** (or **Read & Speak**)
2. **System Voice → Manage Voices…** (or the ⓘ next to it)
3. Pick your language, tick the **Siri Voice** entries, and wait for the download
4. Check with `siri-say --siri -v ?`

📖 [Change the voice your Mac uses to speak text](https://support.apple.com/guide/mac-help/change-the-voice-your-mac-uses-to-speak-text-mchlp2290/mac)

### Personal Voice

Needs Apple silicon, macOS 14+ and a supported language (e.g. English US).

1. **System Settings → Accessibility → Personal Voice** (under **Speech** on newer macOS)
2. **Create a Personal Voice**, then record the prompts. Your Mac processes the voice overnight, so leave it charging.
3. Turn on **Allow Apps to Request to Use**
4. Run `siri-say --personal "Hello"` and click **Allow** if asked

📖 [Create a Personal Voice on Mac](https://support.apple.com/guide/mac-help/create-a-personal-voice-mchldfd72333/mac) · [iPhone, iPad & Mac overview](https://support.apple.com/en-us/104993)
