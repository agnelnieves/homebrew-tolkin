# This file is the staged template. The live copy lives in the tap repo
# agnelnieves/homebrew-tolkin. The homebrew-release CI job substitutes
# the version string and the four sha256 values on every release using
# sed against the placeholder tokens below. Do not hand-edit the sha256
# lines in this file; they exist only so the formula parses correctly as
# a template. The zeroed sha256 values will not pass `brew install`; that
# is intentional for a staged template.
#
# livecheck is commented out until the first public release of
# agnelnieves/tolkin exists on GitHub Releases. Enable it then.

class Tolkin < Formula
  desc "Privacy-first AI token analyzer for agent workflows"
  homepage "https://github.com/agnelnieves/tolkin"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.12.0/tolkin-v0.12.0-darwin-arm64.tar.gz"
      sha256 "3a074b9cea7ab87d00062f4f1a1765b84ea5fbefc6d242a965cb2170911fc811"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.12.0/tolkin-v0.12.0-darwin-x64.tar.gz"
      sha256 "30e91f18133a8d570d925e2f3cd12bda69f1cc2de04d4d8ebf65c9d4549a6f7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.12.0/tolkin-v0.12.0-linux-arm64.tar.gz"
      sha256 "52395d6d21399c74dd8e0445e5f9d570c17edd07db66adbd7aa23f0ff720fca4"
    end

    on_intel do
      url "https://github.com/agnelnieves/tolkin/releases/download/v0.12.0/tolkin-v0.12.0-linux-x64.tar.gz"
      sha256 "a67ad5b52f8ef2e5dcb92c8f341b35da094be12ef248f59af54838d6cd64f47c"
    end
  end

  def install
    bin.install "tolkin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tolkin --version")
  end

  # livecheck do
  #   url :stable
  #   strategy :github_latest
  # end
  # Enable the livecheck block above after the first release exists at
  # https://github.com/agnelnieves/tolkin/releases so Homebrew can track
  # new versions automatically.
end
