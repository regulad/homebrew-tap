# Don't submit this to homebrew-cask. On macOS, OBS doesn't load plugins from
# the system's Library, so the cask has to link its install into the user's,
# and homebrew-cask doesn't take OBS plugin casks that work around that
# (Homebrew/homebrew-cask#235792). The unsigned package also fails its
# Gatekeeper check.
cask "obs-shaderfilter" do
  version "2.6.1"
  sha256 arm:          "bf47067b82b9d1815978485df620bcc150543c5284da119fe6115576619881f8",
         intel:        "bf47067b82b9d1815978485df620bcc150543c5284da119fe6115576619881f8",
         x86_64_linux: "51db19fdf737c236fd7c6583cbcf3690c4b0bf18ad7d6d15610e632839cf687d"

  on_macos do
    url "https://github.com/exeldro/obs-shaderfilter/releases/download/#{version}/obs-shaderfilter-#{version}-macos-universal.pkg"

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
  # Upstream's Linux build is made on Ubuntu 22.04. It loads, and compiles its
  # example shaders' corner_pin.shader, in OBS 33.0.2 from the OBS project's
  # PPA on Ubuntu 26.04 and 26.10, and in Fedora's OBS 32.1.1 and 32.2.2.
  # It goes under ~/.config, as it is laid out: every one of those reads
  # <name>/bin/64bit there, where ~/.local/share/obs-studio/plugins is read
  # from OBS 33 on alone, and takes <name>/<name>.so.
  on_linux do
    url "https://github.com/exeldro/obs-shaderfilter/releases/download/#{version}/obs-shaderfilter-#{version}-ubuntu-22.04.tar.gz"

    depends_on arch: :x86_64

    artifact "obs-shaderfilter",
             target: "#{Dir.home}/.config/obs-studio/plugins/obs-shaderfilter"
  end

  name "OBS Shaderfilter"
  desc "Apply user-written shaders to sources in OBS Studio"
  homepage "https://github.com/exeldro/obs-shaderfilter"

  livecheck do
    url :url
    strategy :github_latest
  end
end
