# regulad's terminal_polyfill, built from its release's source with cargo.
class TerminalPolyfill < Formula
  desc "Carries out the OSC 52 copies and OSC 777 notifications a terminal lacks"
  homepage "https://github.com/regulad/terminal_polyfill"
  url "https://github.com/regulad/terminal_polyfill/archive/refs/tags/v2026.12.29.tar.gz"
  sha256 "af091ebac18bc8f53924f5c5775b7b3dfea0292acf35fc51c19b2b0a602bf8b0"
  license "AGPL-3.0-or-later"
  head "https://github.com/regulad/terminal_polyfill.git", branch: "master"

  bottle do
    root_url "https://github.com/regulad/homebrew-tap/releases/download/terminal_polyfill-2026.12.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e4b2b8d377469d6b820e7619d42a35bdea7d654e238db350b2dc1c815fafa0fb"
    sha256 cellar: :any,                 x86_64_linux: "ac73dc89a8337db1bdee2d99da8332335299ecf9e704d36acba05e6caa0115fb"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    # The program it wraps sees TERM_POLYFILL=1, terminal or not.
    output = shell_output("#{bin}/terminal_polyfill sh -c 'printf polyfilled=%s \"$TERM_POLYFILL\"'")
    assert_match "polyfilled=1", output
  end
end
