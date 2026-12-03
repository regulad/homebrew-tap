# LTeX+ LS with regulad's pull requests ltex-plus/ltex-ls-plus#233 and #234,
# which upstream hasn't released yet, and its ltex-cli-plus from lsp-cli-plus
# with ltex-plus/lsp-cli-plus#68, #70, #71 and #72. regulad/jobs's
# ltex-plus/ltex-ls-plus builds regulad/ltex-ls-plus's combo/233-234 and
# deploys it to Nexus as a snapshot, which this formula pins (AGENTS.md). It
# installs as homebrew-core's ltex-ls-plus does, from the same tarball that
# formula builds, on Homebrew's Java.
class LtexLsPlusAT1901Pr233Pr234 < Formula
  desc "LTeX+ Language Server, with regulad's pull requests 233 and 234"
  homepage "https://github.com/regulad/ltex-ls-plus/tree/combo/233-234"
  url "https://repo.regulad.xyz/repository/maven-snapshots/org/bsplines/ltexls-plus/19.0.1-pr233.pr234-SNAPSHOT/ltexls-plus-19.0.1-pr233.pr234-20261203.150828-1.tar.gz"
  version "19.0.1-pr233.pr234-20261203.150828-1"
  sha256 "b55b9fea0b79dee1bc6056e59b0c5586665f8db67286ce75f107184f02b2e864"
  license all_of: ["MPL-2.0", "LGPL-2.1-or-later"]

  # The snapshot's newest timestamped version, from its Maven metadata.
  livecheck do
    url "https://repo.regulad.xyz/repository/maven-snapshots/org/bsplines/ltexls-plus/19.0.1-pr233.pr234-SNAPSHOT/maven-metadata.xml"
    regex(%r{<timestamp>(\d+\.\d+)</timestamp>\s*<buildNumber>(\d+)</buildNumber>}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |timestamp, build| "19.0.1-pr233.pr234-#{timestamp}-#{build}" }
    end
  end

  # Its commands are homebrew-core's ltex-ls-plus's (AGENTS.md).
  keg_only :versioned_formula

  depends_on "openjdk"

  def install
    rm Dir["bin/*.bat"]
    libexec.install Dir["*"]
    %w[ltex-ls-plus ltex-cli-plus].each do |command|
      (bin/command).write_env_script libexec/"bin"/command, Language::Java.overridable_java_home_env
    end
  end

  test do
    (testpath/"test").write "She say wrong.\n"
    assert_match "[HE_VERB_AGR]", shell_output("#{bin}/ltex-cli-plus #{testpath}/test", 3)
  end
end
