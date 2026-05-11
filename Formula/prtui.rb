# Homebrew formula for prtui.
#
# This file is the source of truth — CI publishes the rendered
# version into the tap repo on tag push (the `homebrew` job in
# `.github/workflows/release.yml`).
#
# Recommended tap repo name: `thalesbruno/homebrew-tap`. With that,
# users install with:
#
#   brew install thalesbruno/tap/prtui
#
# (The middle slug is the tap repo's name minus the `homebrew-`
# prefix. So `homebrew-tap` -> `tap`.)
#
# Set the GitHub repo variable HOMEBREW_TAP_REPO=thalesbruno/homebrew-tap
# and the secret HOMEBREW_TAP_TOKEN (PAT with write to that repo) and
# CI keeps the formula in sync with each release.
#
# Replace the `0.4.1` and `__SHA256_*__` placeholders with each
# release's actual values (the workflow handles this automatically).

class Prtui < Formula
  desc "Terminal UI for managing GitHub pull requests"
  homepage "https://github.com/thalesbruno/prtui"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-darwin-arm64.tar.gz"
      sha256 "a5a1d42338074d0029923c9e08237d70367d74f97f0610b5cc42a32b4b4db6bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-linux-arm64.tar.gz"
      sha256 "3f32ec065228b6b8f95698d60c3654f0a1ad8aed8a07be6c854e50e0f253af68"
    end
    on_intel do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-linux-x64.tar.gz"
      sha256 "b8713cccda75bdd8725374c35d047a2522aa868976b8f7be143be7d367c08ea6"
    end
  end

  depends_on "gh"

  def install
    binary_name = "prtui-#{Hardware::CPU.intel? ? "" : "arm"}#{Hardware::CPU.intel? ? "x64" : "64"}"
    # The tarball contains prtui-<platform>-<arch>; rename to plain `prtui`.
    Dir["prtui-*"].each do |f|
      bin.install f => "prtui"
      break
    end
  end

  test do
    # The TUI doesn't have --version; just check the binary is executable.
    assert_predicate bin/"prtui", :executable?
  end
end
