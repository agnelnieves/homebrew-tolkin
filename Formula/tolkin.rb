# This file is the staged template. The live copy lives in the tap repo
# agnelnieves/homebrew-tolkin. The homebrew-release CI job substitutes
# the version string and the four sha256 values on every release using
# sed against the placeholder tokens below. Do not hand-edit the sha256
# lines in this file; they exist only so the formula parses correctly as
# a template. The zeroed sha256 values will not pass `brew install`; that
# is intentional for a staged template.
#
# livecheck enabled 2026-06-11: the first public release (v0.14.0)
# exists on GitHub Releases, so Homebrew can track new versions.

class Tolkin < Formula
  desc "Privacy-first AI token analyzer for agent workflows"
  homepage "https://github.com/agnelnieves/tolkin"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.14.0/tolkin-v0.14.0-darwin-arm64.tar.gz"
      sha256 "65ca9a0e7395edd272cd53bff2ec4542a027743bb3601d587662299bc9f105ec"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.14.0/tolkin-v0.14.0-darwin-x64.tar.gz"
      sha256 "8f2df9f48b5c534ac7f15e3c4e2aaeaf85e9b9cd06f6b851c58635f5140d9a4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.14.0/tolkin-v0.14.0-linux-arm64.tar.gz"
      sha256 "d58e628f8f30c020605a7f42e80d8430210ce131624789cb84e4bd81db820cab"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.14.0/tolkin-v0.14.0-linux-x64.tar.gz"
      sha256 "1baeaa795a25f21575604f1d45d6ad93f6c0164f9c1102b4b3ea3dde74735840"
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
