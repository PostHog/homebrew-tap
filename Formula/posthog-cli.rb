class PosthogCli < Formula
  desc "The command line interface for PostHog 🦔"
  homepage "https://posthog.com"
  version "0.20.3"
  disable! date: "2027-01-18", because: "is replaced by hog", replacement_formula: "posthog/tap/hog"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-aarch64-apple-darwin.tar.gz"
      sha256 "923bb2d360197c70eec17fe9239e1b90d59f1c317a83c18176572c6648dc541f"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-aarch64-apple-darwin.tar.gz"
      sha256 "923bb2d360197c70eec17fe9239e1b90d59f1c317a83c18176572c6648dc541f"
    end
    if Hardware::CPU.intel?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-x86_64-apple-darwin.tar.gz"
      sha256 "d8628103f5cb355106be174feb48e7e50babe28f325c912a214143bd6eeb009e"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-x86_64-apple-darwin.tar.gz"
      sha256 "d8628103f5cb355106be174feb48e7e50babe28f325c912a214143bd6eeb009e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d204488a2217ecdcaa8c3bfb5d28b73174cef9d4c1c3a2adc3621c3f3b9e3e08"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d204488a2217ecdcaa8c3bfb5d28b73174cef9d4c1c3a2adc3621c3f3b9e3e08"
    end
    if Hardware::CPU.intel?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c96c7dd44b1f8a16ab0d9bf969239d4c09ff20459adc79efb3119980e0d0871"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c96c7dd44b1f8a16ab0d9bf969239d4c09ff20459adc79efb3119980e0d0871"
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
