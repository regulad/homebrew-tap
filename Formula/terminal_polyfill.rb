# regulad's terminal_polyfill, built from its release's source with cargo.
class TerminalPolyfill < Formula
  desc "Carries out the OSC 52 copies and OSC 777 notifications a terminal lacks"
  homepage "https://github.com/regulad/terminal_polyfill"
  url "https://github.com/regulad/terminal_polyfill/archive/refs/tags/v2026.12.29.tar.gz"
  sha256 "af091ebac18bc8f53924f5c5775b7b3dfea0292acf35fc51c19b2b0a602bf8b0"
  license "AGPL-3.0-or-later"
  head "https://github.com/regulad/terminal_polyfill.git", branch: "master"

  bottle do
    root_url "https://github.com/regulad/homebrew-tap/releases/download/terminal_polyfill-2026.12.29"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "01933a7378b2e281ee481f5a94b2f5537853fea8f7ed87d1fb902ad87a66ae3a"
    sha256 cellar: :any,                 x86_64_linux: "059bb3ea1a08cde8909afe5b8381defca4559bb3a1ab77baa07a076bc3732b01"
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
