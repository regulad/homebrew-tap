cask "obs-backgroundremoval" do
  version "2.1.0"
  sha256 "41c8f92a86d9ce3aaa97ed3a94e55d4d79c95f92e16551242c8fb87878881f79"

  url "https://github.com/royshil/obs-backgroundremoval/releases/download/#{version}/obs-backgroundremoval-#{version}-macos.pkg"
  name "OBS Background Removal"
  desc "Background removal filter for OBS Studio"
  homepage "https://github.com/royshil/obs-backgroundremoval"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  pkg "obs-backgroundremoval-#{version}-macos.pkg"

  # The package installs into /Library, and OBS loads .plugin bundles from the
  # user's Library alone, so the plugin is linked there, as DistroAV's own cask
  # does (DistroAV/homebrew-tap). A copy installed by hand makes way.
  postflight_steps do
    remove ["Library/Application Support/obs-studio/plugins/obs-backgroundremoval.plugin"],
           recursive: true, base: :home
    mkdir_p "Library/Application Support/obs-studio/plugins", base: :home
    symlink "/Library/Application Support/obs-studio/plugins/obs-backgroundremoval.plugin",
            "Library/Application Support/obs-studio/plugins/obs-backgroundremoval.plugin",
            source_base: :absolute, target_base: :home, remove_on_uninstall: true
  end

  uninstall pkgutil: "com.royshilkrot.obs-backgroundremoval"
end
