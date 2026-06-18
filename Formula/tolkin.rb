# This file is the staged template. The live copy lives in the tap repo
# agnelnieves/homebrew-tolkin. The homebrew-release CI job substitutes
# the version string and the four sha256 values on every release using
# sed against the placeholder tokens below. Do not hand-edit the sha256
# lines in this file; they exist only so the formula parses correctly as
# a template. The zeroed sha256 values will not pass `brew install`; that
# is intentional for a staged template.
#
# livecheck enabled 2026-06-11: the first public release (v0.15.1)
# exists on GitHub Releases, so Homebrew can track new versions.

class Tolkin < Formula
  desc "Privacy-first AI token analyzer for agent workflows"
  homepage "https://github.com/agnelnieves/tolkin"
  version "0.15.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.3/tolkin-v0.15.3-darwin-arm64.tar.gz"
      sha256 "9105724e82d677c393b3a66c56e2170834a0c95be7b393b37fc57c90d6b67d26"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.3/tolkin-v0.15.3-darwin-x64.tar.gz"
      sha256 "c1f4e5659698593b018b317781df7a5169645fa2454b30b818f353e61f368517"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.3/tolkin-v0.15.3-linux-arm64.tar.gz"
      sha256 "fe4d962cb4d01b87594e06df5251c1ffb4e13800c4c16a0c424f7f887b781a50"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.3/tolkin-v0.15.3-linux-x64.tar.gz"
      sha256 "7c15e57345ca917fa89da3a8612ff7edec5fa8a7d4c2829037b3de94daab0dd8"
    end
  end

  def install
    bin.install "tolkin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tolkin --version")
  end

  livecheck do
    url :stable
    strategy :github_latest
  end
end
