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

On macOS, `obs-backgroundremoval`, `obs-composite-blur`, `obs-audio-monitor` and
`obs-shaderfilter` install those OBS Studio plugins from their projects' own packages, as in
`brew install --cask regulad/tap/obs-composite-blur`. Homebrew's own
`obs-backgroundremoval` cask is disabled, and it has none of the other three.
DistroAV publishes its own tap: `distroav/tap/distroav`.

On Linux, `obs-chronotv`, regulad's ChronoTV, puts its plugin in
`~/.local/share/obs-studio/plugins`, for an OBS 33 that doesn't run from
Flatpak. `obs-shaderfilter` puts its plugin in `~/.config/obs-studio/plugins`,
for an OBS 32 or 33 that doesn't run from Flatpak, on x86-64. `obs-livesplit-one`
puts LiveSplit One there too, on x86-64 and ARM64.

`brew install regulad/tap/terminal_polyfill` builds regulad's
[terminal_polyfill](https://github.com/regulad/terminal_polyfill), which gives a
terminal the OSC 52 copies and OSC 777 notifications it lacks.

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

## LLM usage

<!--AI_USAGE_DISCLOSED-->
Anthropic's Claude Code using the models Claude Opus 5.5 and Claude Sonnet 5.6
was used to accelerate the iteration of this project.
OpenAI Codex helped package the NDI runtime for Linux.
