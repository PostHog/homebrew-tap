class PosthogCli < Formula
  desc "The command line interface for PostHog 🦔"
  homepage "https://posthog.com"
  version "0.20.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://releases.posthog.com/posthog-cli/v0.20.2/posthog-cli-aarch64-apple-darwin.tar.gz"
      sha256 "6c5c6dda4d74f3b1fcaa923415ad4bd398b3ecf781a90117e01f0ab367a0e056"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.2/posthog-cli-aarch64-apple-darwin.tar.gz"
      sha256 "6c5c6dda4d74f3b1fcaa923415ad4bd398b3ecf781a90117e01f0ab367a0e056"
    end
    if Hardware::CPU.intel?
      url "https://releases.posthog.com/posthog-cli/v0.20.2/posthog-cli-x86_64-apple-darwin.tar.gz"
      sha256 "91c849ad91c8cba7d431a3b8986156bd967b8524b8af3cb59b78ee72b429b607"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.2/posthog-cli-x86_64-apple-darwin.tar.gz"
      sha256 "91c849ad91c8cba7d431a3b8986156bd967b8524b8af3cb59b78ee72b429b607"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://releases.posthog.com/posthog-cli/v0.20.2/posthog-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17c625e0b1dca269ed252899feaaceaac1971548bdc8b20ab001bc32e8d0c998"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.2/posthog-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17c625e0b1dca269ed252899feaaceaac1971548bdc8b20ab001bc32e8d0c998"
    end
    if Hardware::CPU.intel?
      url "https://releases.posthog.com/posthog-cli/v0.20.2/posthog-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "850f28c97701191530ab3874ff561dc00199810045d68388bfa83128ee764461"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.2/posthog-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "850f28c97701191530ab3874ff561dc00199810045d68388bfa83128ee764461"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "posthog-cli"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "posthog-cli"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "posthog-cli"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "posthog-cli"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
