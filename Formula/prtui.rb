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
# Replace the `0.4.2` and `__SHA256_*__` placeholders with each
# release's actual values (the workflow handles this automatically).

class Prtui < Formula
  desc "Terminal UI for managing GitHub pull requests"
  homepage "https://github.com/thalesbruno/prtui"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-darwin-arm64.tar.gz"
      sha256 "c59c123958fecc7d782369aa17fae36e2cb0bf54653fe4f9b8b38f6b084208c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-linux-arm64.tar.gz"
      sha256 "27d2e2df617a82d741a1c77fe6d7cfe94cc66e66f45da20471f2375ed55fb148"
    end
    on_intel do
      url "https://github.com/thalesbruno/prtui/releases/download/v#{version}/prtui-linux-x64.tar.gz"
      sha256 "19d42f0728b61e4f7deaa1945179b14af0ddcf258a5c92afd68bb99f76c904c6"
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
