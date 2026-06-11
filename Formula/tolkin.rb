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
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.1/tolkin-v0.15.1-darwin-arm64.tar.gz"
      sha256 "75ed29ec665261582a459b3894112d03aa629c5cbc15cc878fd97587a453c067"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.1/tolkin-v0.15.1-darwin-x64.tar.gz"
      sha256 "e063527f5fd226afda5d7941ef82a244341b8b607df2a6d748450fa233e4a154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.1/tolkin-v0.15.1-linux-arm64.tar.gz"
      sha256 "936a45d883222d4cc59b7d11f2c115351d3f1ebee1524f4f9a2b31a26e24864d"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.15.1/tolkin-v0.15.1-linux-x64.tar.gz"
      sha256 "d2596240966128ca3ef8b70f5d1f6eaa116f871be29ca031b19ea78b41b7eb7c"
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
