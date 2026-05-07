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
# Replace the `0.3.3` and `__SHA256_*__` placeholders with each
# release's actual values (the workflow handles this automatically).

class Gitui < Formula
  desc "Terminal UI for managing GitHub pull requests"
  homepage "https://github.com/thalesbruno/gitui"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-darwin-arm64.tar.gz"
      sha256 "b03c7214875981f51fdaa058f549e4e0fcbf767dc8baaceaadf9c4702c5a29e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-linux-arm64.tar.gz"
      sha256 "c73d784cb9dba715ba0a890ad620e1e037b75fb24b84c8d19e48e8844f0eaf7f"
    end
    on_intel do
      url "https://github.com/thalesbruno/gitui/releases/download/v#{version}/gitui-linux-x64.tar.gz"
      sha256 "9bde21b8b325240170dea2529c8f03c414cc4497fd08898b8a562ae700c20e1d"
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
