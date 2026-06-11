# This file is the staged template. The live copy lives in the tap repo
# agnelnieves/homebrew-tolkin. The homebrew-release CI job substitutes
# the version string and the four sha256 values on every release using
# sed against the placeholder tokens below. Do not hand-edit the sha256
# lines in this file; they exist only so the formula parses correctly as
# a template. The zeroed sha256 values will not pass `brew install`; that
# is intentional for a staged template.
#
# livecheck enabled 2026-06-11: the first public release (v0.13.0)
# exists on GitHub Releases, so Homebrew can track new versions.

class Tolkin < Formula
  desc "Privacy-first AI token analyzer for agent workflows"
  homepage "https://github.com/agnelnieves/tolkin"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.13.0/tolkin-v0.13.0-darwin-arm64.tar.gz"
      sha256 "341d52dba5471a65ec57b8e0b1412426662a3783c2968448bdc1e32f83ce039c"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.13.0/tolkin-v0.13.0-darwin-x64.tar.gz"
      sha256 "9ce86a366caf98ca29d7e2c85284eeb0d16cd229b83ae922a5003a8f28e49b23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.13.0/tolkin-v0.13.0-linux-arm64.tar.gz"
      sha256 "6821e5c7a7dbd24d376cbd018542f6dafde333a032353b110e5e4a9a0505be0f"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.13.0/tolkin-v0.13.0-linux-x64.tar.gz"
      sha256 "fb06e5d26c7ed0f26014cc82bd87edfa88dfef7b4cb769e31e0732ac0413771f"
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
