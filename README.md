# Regulad Tap

## How do I install these formulae?

`brew install regulad/tap/<formula>`

Or `brew tap regulad/tap` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "regulad/tap"
brew "<formula>"
```

## Documentation

On Linux, `brew install --cask regulad/tap/ndi-runtime` installs the proprietary
NDI runtime for x86-64 or ARM64. Set `NDI_RUNTIME_DIR_V6` to
`$(brew --prefix)/lib/ndi-runtime` for applications that load it dynamically.
On macOS use Homebrew's `libndi` cask.

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

## LLM usage

<!--AI_USAGE_DISCLOSED-->
Anthropic's Claude Code using the model Claude Opus 5.5 was used to accelerate
the iteration of this project.
OpenAI Codex helped package the NDI runtime for Linux.
