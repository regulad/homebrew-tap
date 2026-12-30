# regulad's terminal_polyfill, built from its release's source with cargo.
class TerminalPolyfill < Formula
  desc "Carries out the OSC 52 copies and OSC 777 notifications a terminal lacks"
  homepage "https://github.com/regulad/terminal_polyfill"
  url "https://github.com/regulad/terminal_polyfill/archive/refs/tags/v2026.12.1.tar.gz"
  sha256 "d5a8f62072fa11a3b835dcfecae9044f4be07d1c8d27dbf8fcc50c95220b7212"
  license "AGPL-3.0-or-later"
  head "https://github.com/regulad/terminal_polyfill.git", branch: "master"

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
