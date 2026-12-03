# Agent notes for `regulad/homebrew-tap`

This is the `regulad/tap` Homebrew tap. [README.md](README.md) lists what it
holds.

## What belongs here

- The tap adds packages that Homebrew's own repositories, homebrew-core and
  homebrew-cask, don't carry. A package they carry stays theirs.
- A package here is either our own software, or another project's software as
  that project releases it. Our own patched forks don't belong here; the one
  exception is a build with our unmerged pull requests, below.
- Most packages here should be contributed to homebrew-core or homebrew-cask,
  the canonical repositories of the formulae and casks Homebrew installs, and
  removed from here once they are accepted there.
- A package we build from another project's untouched source, as
  `regulad/nssm` builds `nssm` for the regulad scoop bucket, is the exception
  to the first rule and the last. It is interchangeable with the project's own,
  so it may be here while Homebrew's own repositories carry the same software,
  and it needn't be removed once they do.

## Builds with our pull requests

- A build of another project with our unmerged pull requests is never packaged
  under the name of that project's formula. It is a versioned formula,
  `<name>@<version>-pr<N>.pr<M>`, such as `ltex-ls-plus@19.0.1-pr233.pr234`: the
  upstream version it builds toward, then each pull request it carries, in
  order.
- The part after `@` starts with a digit. Homebrew names a formula's class by
  turning `@` into `AT` only before a digit (`Formulary.class_s`), so
  `ltex-ls-plus@pr233.pr234` would need a class named `LtexLsPlus@pr233Pr234`,
  which Ruby can't define.
- It installs a Maven snapshot that a Jenkins job (`regulad/jobs`) builds from
  the fork's `combo/<N>-<M>` branch, or from the pull request's own branch when
  it carries only one, and deploys to Nexus's `maven-snapshots` under the
  project's own coordinates, as `<version>-pr<N>.pr<M>-SNAPSHOT`. The formula
  pins one snapshot, by its timestamped version and its hash, so a rebuild of
  the same pull requests is an ordinary upgrade of the same formula. Unlike
  `regulad/opentofu-registry`'s versions, such as
  `0.118.0-pr3204.pr3207.pr3209.1`, the name carries no build number: the
  snapshot's timestamp takes its place.
- It is `keg_only :versioned_formula`, as Homebrew's own versioned formulae
  are, since its commands are the upstream formula's. `brew style` refuses
  `conflicts_with` in a versioned formula (`FormulaAudit/Conflicts`). Being
  keg-only, it can be installed beside the upstream formula, and isn't linked
  into Homebrew's prefix until `brew link --force` links it, which a later
  `brew upgrade` keeps. `regulad/dotfiles` uninstalls the upstream formula and
  links this one.
- Once upstream has released every pull request a versioned formula carries,
  the formula goes.
