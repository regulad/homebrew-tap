# Codebook's language server with regulad's changes that upstream hasn't
# released: blopker/codebook#154, word lists from local files as dictionaries,
# ported onto Codebook's main, and on top of it `relative_to = "project"` for
# them, which has no pull request yet. regulad/codebook's ci branch builds its
# combo/154-project-relative branch and releases it, and this formula builds
# the same commit from source with cargo, as homebrew-core's codebook-lsp
# does, with the release's version (AGENTS.md).
class CodebookLspAT041Pr154ProjectRelative < Formula
  desc "Code-aware spell checker language server, with blopker/codebook#154"
  homepage "https://github.com/regulad/codebook/tree/combo/154-project-relative"
  url "https://github.com/regulad/codebook/archive/2318eee2c400b9b207581b8cf632e8319d659747.tar.gz"
  version "0.4.1-pr154.project-relative.20261204162759"
  sha256 "3c3b2130b266931025e8ca2b327f50c01420eaf226fbe957a1a1bfff24157588"
  license "MIT"

  # The newest release of the same changes. Its notes name the commit it was
  # built from, which url takes, with that tarball's sha256.
  livecheck do
    url "https://github.com/regulad/codebook"
    regex(/^v?(0\.4\.1-pr154\.project-relative\.\d+)$/i)
    strategy :github_releases
  end

  # Its command is homebrew-core's codebook-lsp's (AGENTS.md).
  keg_only :versioned_formula

  depends_on "rust" => :build

  # Unlike homebrew-core's codebook-lsp, no separate fetch phase
  # (`def fetch` with `std_cargo_fetch_args`) and so no
  # `deny_network_access!`: the Homebrew regulad/dotfiles pins for x86_64
  # macOS 14 to 26 (6.0.20, its brew-tiers.toml), the Rosetta brew on Apple
  # Silicon included, predates them, and failed here with a NameError.
  def install
    system "cargo", "install", *std_cargo_args(path: "crates/codebook-lsp")
  end

  test do
    assert_match "codebook-lsp 0.4.1", shell_output("#{bin}/codebook-lsp --version")

    # A project config one directory up, whose word list is relative to the
    # project: the directory the check runs from, not the config's. The word
    # list is its only dictionary, as en_us is a download.
    (testpath/"codebook.toml").write <<~TOML
      dictionaries = ["project-words"]

      [[custom_dictionaries_definitions]]
      name = "project-words"
      path = "words.txt"
      relative_to = "project"
    TOML
    (testpath/"sub").mkpath
    (testpath/"sub/test.py").write "def quuxle_frobnicate():\n    pass\n"
    cd testpath/"sub" do
      assert_match "quuxle", shell_output("#{bin}/codebook-lsp lint test.py", 1)
      (testpath/"sub/words.txt").write "quuxle\nfrobnicate\n"
      shell_output("#{bin}/codebook-lsp lint test.py")
    end
  end
end
