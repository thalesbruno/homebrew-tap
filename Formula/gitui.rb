# Homebrew formula for gitui.
#
# This file is the source of truth — CI publishes the rendered
# version into the tap repo on tag push (the `homebrew` job in
# `.github/workflows/release.yml`).
#
# Recommended tap repo name: `thalesbruno/homebrew-tap`. With that,
# users install with:
#
#   brew install thalesbruno/tap/gitui
#
# (The middle slug is the tap repo's name minus the `homebrew-`
# prefix. So `homebrew-tap` -> `tap`.)
#
# Set the GitHub repo variable HOMEBREW_TAP_REPO=thalesbruno/homebrew-tap
# and the secret HOMEBREW_TAP_TOKEN (PAT with write to that repo) and
# CI keeps the formula in sync with each release.
#
# Replace the `0.3.1` and `__SHA256_*__` placeholders with each
# release's actual values (the workflow handles this automatically).

class Gitui < Formula
  desc "Terminal UI for managing GitHub pull requests"
  homepage "https://github.com/thalesbruno/gitui"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-darwin-arm64.tar.gz"
      sha256 "4d6d52ff9075c41e59fdbea041f19e12c9a8afb94f83c9e3c2382b1b25b64545"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-linux-arm64.tar.gz"
      sha256 "41cd084511e0e7077868e0bef71e8f84a9271cdc0208e6e1baf062e5014f3690"
    end
    on_intel do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-linux-x64.tar.gz"
      sha256 "01eeff7a0742daa0fa397850400186c976b21f700b88c49501d8f8e44f335f9f"
    end
  end

  depends_on "gh"

  def install
    binary_name = "gitui-#{Hardware::CPU.intel? ? "" : "arm"}#{Hardware::CPU.intel? ? "x64" : "64"}"
    # The tarball contains gitui-<platform>-<arch>; rename to plain `gitui`.
    Dir["gitui-*"].each do |f|
      bin.install f => "gitui"
      break
    end
  end

  test do
    # The TUI doesn't have --version; just check the binary is executable.
    assert_predicate bin/"gitui", :executable?
  end
end
