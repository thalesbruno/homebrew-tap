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
# Replace the `0.3.2` and `__SHA256_*__` placeholders with each
# release's actual values (the workflow handles this automatically).

class Gitui < Formula
  desc "Terminal UI for managing GitHub pull requests"
  homepage "https://github.com/thalesbruno/gitui"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-darwin-arm64.tar.gz"
      sha256 "547fbd365e138789ec3ef47680d2a213b8924afd3de31e193e9877a3d4fbf3aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-linux-arm64.tar.gz"
      sha256 "dd1732cb8d1e588c81e0bf42b198a709208518e872a1c65046afa19b4eb049eb"
    end
    on_intel do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-linux-x64.tar.gz"
      sha256 "3901fdc8d5a25ec56dc435c0ebb25d4402648c44123643be433b4eeced4ed475"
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
