# LiveSplit One as an OBS source, from upstream's release. Linux alone:
# upstream's macOS build is only ad hoc signed, so a cask could install it only
# by removing Gatekeeper's quarantine mark. On Windows it comes from the regulad
# scoop bucket, and on Flatpak from Flathub.
cask "obs-livesplit-one" do
  arch arm: "aarch64", intel: "x86_64_v3"

  version "0.5.3"
  sha256 arm64_linux:  "578e59bc679e8c99ed4d03f93c8a6945d8502d27b7cf2d4647ec5a1fcd05c6fa",
         x86_64_linux: "fbd967a1c464ce663f138621ac7068fcaa28fc86162d5f00063009bdb92be841"

  url "https://github.com/LiveSplit/obs-livesplit-one/releases/download/v#{version}/obs-livesplit-one-v#{version}-#{arch}-unknown-linux-gnu.tar.gz"
  name "obs-livesplit-one"
  desc "LiveSplit One speedrun timer as an OBS Studio source"
  homepage "https://github.com/LiveSplit/obs-livesplit-one"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  # Under ~/.config, as it is laid out: OBS 32 and 33 both read <name>/bin/64bit
  # there, and take the library by its lib name.
  artifact "obs-livesplit-one",
           target: "#{Dir.home}/.config/obs-studio/plugins/obs-livesplit-one"
end
