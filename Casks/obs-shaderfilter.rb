# Don't submit this to homebrew-cask. OBS doesn't load plugins from the
# system's Library, so the cask has to link its install into the user's, and
# homebrew-cask doesn't take OBS plugin casks that work around that
# (Homebrew/homebrew-cask#235792). The unsigned package also fails its
# Gatekeeper check.
cask "obs-shaderfilter" do
  version "2.6.1"
  sha256 "bf47067b82b9d1815978485df620bcc150543c5284da119fe6115576619881f8"

  url "https://github.com/exeldro/obs-shaderfilter/releases/download/#{version}/obs-shaderfilter-#{version}-macos-universal.pkg"
  name "OBS Shaderfilter"
  desc "Apply user-written shaders to sources in OBS Studio"
  homepage "https://github.com/exeldro/obs-shaderfilter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  pkg "obs-shaderfilter-#{version}-macos-universal.pkg"

  # The package installs into /Library, and OBS loads .plugin bundles from the
  # user's Library alone, so the plugin is linked there, as DistroAV's own cask
  # does (DistroAV/homebrew-tap). A copy installed by hand makes way.
  postflight_steps do
    remove ["Library/Application Support/obs-studio/plugins/obs-shaderfilter.plugin"],
           recursive: true, base: :home
    mkdir_p "Library/Application Support/obs-studio/plugins", base: :home
    symlink "/Library/Application Support/obs-studio/plugins/obs-shaderfilter.plugin",
            "Library/Application Support/obs-studio/plugins/obs-shaderfilter.plugin",
            source_base: :absolute, target_base: :home, remove_on_uninstall: true
  end

  uninstall pkgutil: "com.exeldro.obs-shaderfilter"
end
