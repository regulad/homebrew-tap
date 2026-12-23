# Don't submit this to homebrew-cask. OBS doesn't load plugins from the
# system's Library, so the cask has to link its install into the user's, and
# homebrew-cask doesn't take OBS plugin casks that work around that
# (Homebrew/homebrew-cask#235792). The unsigned package also fails its
# Gatekeeper check.
cask "obs-composite-blur" do
  version "1.6.1"
  sha256 "8f9a9ed54a8718fd60888837518b8916cd391c65e0335cfff9bef9daa462c7a3"

  url "https://github.com/FiniteSingularity/obs-composite-blur/releases/download/v#{version}/obs-composite-blur-#{version}-macos-universal.pkg"
  name "Composite Blur"
  desc "Blur and pixelation filters for OBS Studio"
  homepage "https://github.com/FiniteSingularity/obs-composite-blur"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  pkg "obs-composite-blur-#{version}-macos-universal.pkg"

  # The package installs into /Library, and OBS loads .plugin bundles from the
  # user's Library alone, so the plugin is linked there, as DistroAV's own cask
  # does (DistroAV/homebrew-tap). A copy installed by hand makes way.
  postflight_steps do
    remove ["Library/Application Support/obs-studio/plugins/obs-composite-blur.plugin"],
           recursive: true, base: :home
    mkdir_p "Library/Application Support/obs-studio/plugins", base: :home
    symlink "/Library/Application Support/obs-studio/plugins/obs-composite-blur.plugin",
            "Library/Application Support/obs-studio/plugins/obs-composite-blur.plugin",
            source_base: :absolute, target_base: :home, remove_on_uninstall: true
  end

  # The package's identifier includes literal single quotes.
  uninstall pkgutil: [
    "'com.f15y.composite-blur'",
    "com.f15y.composite-blur",
  ]
end
