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
# Replace the `0.4.0` and `__SHA256_*__` placeholders with each
# release's actual values (the workflow handles this automatically).

class Prtui < Formula
  desc "Terminal UI for managing GitHub pull requests"
  homepage "https://github.com/thalesbruno/prtui"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-darwin-arm64.tar.gz"
      sha256 "1663dd1ef608372baa3838e40c96654708222992549a30eb862843754e41e902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-linux-arm64.tar.gz"
      sha256 "aaa1ce92ff3c12dfe05f0e2ebc80b7c11f27236acd4698e39b0016b85ae2c636"
    end
    on_intel do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-linux-x64.tar.gz"
      sha256 "f491e2d10b9c6e8556e7446e4e38aec97a045aa1916fec84be27edb4a8d671cf"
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
