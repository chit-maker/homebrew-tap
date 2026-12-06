class Chit < Formula
  desc "Plain text in, beautiful receipts out: the chit command, for ESC/POS thermal receipt printers"
  homepage "https://chit-maker.github.io/chit/"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.0/chit-aarch64-apple-darwin.tar.xz"
      sha256 "f047fb607cb7f2dfc7d3e6cde1b9eb2f6fc0832884e70da011245621784c54a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.0/chit-x86_64-apple-darwin.tar.xz"
      sha256 "e91aafd32a433d7719e813954a9ff8c86ab211e9c6f2da4528bae821b118747c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.0/chit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "26f7d8603087d2c06b5d210d9c43efceecfc2626bcf46a0b2a8f96720e400fc9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.0/chit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "36d5ab3ba209eb25172c9508bb7c94ff83543a37147d5ea0c431aaeec687cac1"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-pc-windows-gnu":             {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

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
      bin.install "chit"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "chit"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "chit"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "chit"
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
