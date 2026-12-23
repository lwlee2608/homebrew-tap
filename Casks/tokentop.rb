cask "tokentop" do
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/tokentop"]
    end
  end

  version "0.4.11"

  on_macos do
    on_arm do
      sha256 "da98a859e84bb474d9630c73647710461df854dc913721a2f9ff73bcedc98c37"
      url "https://github.com/lwlee2608/tokentop/releases/download/v#{version}/tokentop_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "278fa0f061a9d561813036ee6d89c00357a4689b56d2e78fe42d29f936b1a620"
      url "https://github.com/lwlee2608/tokentop/releases/download/v#{version}/tokentop_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "6325dc2c7cab558b056191d67995fd02ee379a886fe18315550ff367ff52ff80"
      url "https://github.com/lwlee2608/tokentop/releases/download/v#{version}/tokentop_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "cea991d6bc22c5a9ff29cee5e5881f2902a237bd7b3360efdf3ecb2cec909384"
      url "https://github.com/lwlee2608/tokentop/releases/download/v#{version}/tokentop_#{version}_linux_amd64.tar.gz"
    end
  end

  name "tokentop"
  desc "Terminal dashboard for monitoring API usage in real time"
  homepage "https://github.com/lwlee2608/tokentop"

  binary "tokentop"

  # No zap stanza required
end
