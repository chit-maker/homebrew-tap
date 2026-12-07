class Chit < Formula
  desc "Plain text in, beautiful receipts out: the chit command, for ESC/POS thermal receipt printers"
  homepage "https://chit-maker.github.io/chit/"
  version "0.6.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.2/chit-aarch64-apple-darwin.tar.xz"
      sha256 "2923c7c43abf1bf3bf490859e0d24a34e505023db2701c41a9dcde74a27a9d11"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.2/chit-x86_64-apple-darwin.tar.xz"
      sha256 "74afdee9ecfd11767843e4d513397e2dc09add720caee1121e212862efae7638"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.2/chit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "5c76427e623458a5e94b3c62d4ec8ac3e8bb1f3adf1032a330047146e8106df5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.2/chit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "427af0f16f0fe849d5c439edb7268e40b5cbf827a53e88115b3d40f0181cd7cf"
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
