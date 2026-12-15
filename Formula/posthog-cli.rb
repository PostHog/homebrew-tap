class PosthogCli < Formula
  desc "The command line interface for PostHog 🦔"
  homepage "https://posthog.com"
  version "0.20.3"
  disable! date: "2027-01-18", because: "is replaced by hog", replacement_formula: "posthog/tap/hog"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-aarch64-apple-darwin.tar.gz"
      sha256 "8dc88dd67e79bb790777dbe020ae560dd64e021a41799ad5baca8dd4c65e84d5"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-aarch64-apple-darwin.tar.gz"
      sha256 "8dc88dd67e79bb790777dbe020ae560dd64e021a41799ad5baca8dd4c65e84d5"
    end
    if Hardware::CPU.intel?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-x86_64-apple-darwin.tar.gz"
      sha256 "b81f81f03fb5a98cc2d310d2061065ae62818afae3fa36f0493046ed93b11587"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-x86_64-apple-darwin.tar.gz"
      sha256 "b81f81f03fb5a98cc2d310d2061065ae62818afae3fa36f0493046ed93b11587"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ba80d33aaa1c399793d5e15ef488cbeb1e0abfff86193496017ef2bf26d8888"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ba80d33aaa1c399793d5e15ef488cbeb1e0abfff86193496017ef2bf26d8888"
    end
    if Hardware::CPU.intel?
      url "https://releases.posthog.com/posthog-cli/v0.20.3/posthog-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5451179116e917a9b63d93131719a6d1cd319e6d6b3ea72e6e9ce36b26d18e3f"
      mirror "https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.3/posthog-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5451179116e917a9b63d93131719a6d1cd319e6d6b3ea72e6e9ce36b26d18e3f"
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
