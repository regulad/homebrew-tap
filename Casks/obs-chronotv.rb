# regulad's own plugin, from its project's Linux release. It builds for OBS 33.
# On Windows, ChronoTV comes from the regulad WinGet source.
cask "obs-chronotv" do
  arch arm: "aarch64", intel: "x86_64"

  version "33.2026.12.15"
  sha256 arm64_linux:  "792313e3c7df0b192186cfbac79f515f6b5dc610c7fc709f1d436c81075939f3",
         x86_64_linux: "129db5ff41e026c781ecb238c3c15fe30dbf5603adce63b2eb020b8d116816b2"

  url "https://github.com/regulad/ChronoTV/releases/download/v#{version}/ChronoTV-#{version}-linux-#{arch}.tar.xz"
  name "ChronoTV for OBS"
  desc "OBS Studio plugin for genlock and frame-accurate alignment of streams"
  homepage "https://github.com/regulad/ChronoTV"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  artifact "chronotv",
           target: "#{Dir.home}/.local/share/obs-studio/plugins/chronotv"
end
