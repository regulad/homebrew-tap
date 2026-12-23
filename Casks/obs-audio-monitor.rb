# Don't submit this to homebrew-cask. OBS doesn't load plugins from the
# system's Library, so the cask has to link its install into the user's, and
# homebrew-cask doesn't take OBS plugin casks that work around that
# (Homebrew/homebrew-cask#235792). The unsigned package also fails its
# Gatekeeper check.
cask "obs-audio-monitor" do
  version "0.10.1"
  sha256 "5d868be6985d0ce7dfbb77ba24ae8c006cb4b0ebc5326b7841efe972590a4f05"

  url "https://github.com/exeldro/obs-audio-monitor/releases/download/#{version}/audio-monitor-#{version}-macos-universal.pkg"
  name "Audio Monitor"
  desc "Audio monitoring filter and dock for OBS Studio"
  homepage "https://github.com/exeldro/obs-audio-monitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  pkg "audio-monitor-#{version}-macos-universal.pkg"

  # The package installs into /Library, and OBS loads .plugin bundles from the
  # user's Library alone, so the plugin is linked there, as DistroAV's own cask
  # does (DistroAV/homebrew-tap). A copy installed by hand makes way.
  postflight_steps do
    remove ["Library/Application Support/obs-studio/plugins/audio-monitor.plugin"],
           recursive: true, base: :home
    mkdir_p "Library/Application Support/obs-studio/plugins", base: :home
    symlink "/Library/Application Support/obs-studio/plugins/audio-monitor.plugin",
            "Library/Application Support/obs-studio/plugins/audio-monitor.plugin",
            source_base: :absolute, target_base: :home, remove_on_uninstall: true
  end

  # The package's identifier includes literal single quotes.
  uninstall pkgutil: [
    "'com.exeldro.audio-monitor'",
    "com.exeldro.audio-monitor",
  ]
end
