class Chit < Formula
  desc "Plain text in, beautiful receipts out: the chit command, for ESC/POS thermal receipt printers"
  homepage "https://chit-maker.github.io/chit/"
  version "0.6.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.3/chit-aarch64-apple-darwin.tar.xz"
      sha256 "120be81359e7454f41592297490ef44d98c45506547f412fe296da4c3ea939cb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.3/chit-x86_64-apple-darwin.tar.xz"
      sha256 "eebc70f173810732f731f23c310a8927b4e703a29a4455166e6975fa2c7bb354"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.3/chit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "a57004acb18bcae6794f77b65e1f0f3b75459ae5dbfb603048dd081282ae998d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.6.3/chit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "c8357d64d6eafb1d500859fabe891ff9d529b428144d919cddbe1fcb504a71cd"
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
