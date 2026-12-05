class Chit < Formula
  desc "Plain text in, beautiful receipts out: the chit command, for ESC/POS thermal receipt printers"
  homepage "https://chit-maker.github.io/chit/"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.5.0/chit-aarch64-apple-darwin.tar.xz"
      sha256 "ca1ebde9bd223da5b525d26e56e1c52f0f16e648f5ad213c1b63747d385a96ac"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.5.0/chit-x86_64-apple-darwin.tar.xz"
      sha256 "72645240285f7be87e2c0e3f32f17c8cf3dcde3587bdb82149c13e52f8f98742"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chit-maker/chit/releases/download/v0.5.0/chit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d49b0e67be33b8e357184c7af75c9f74ca25967e9f31070d99716dcc7a42bc04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chit-maker/chit/releases/download/v0.5.0/chit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "223c35b899a295f9a6cbfb36281a5aadb1b711f07336feca60e7c4c1725c69a3"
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
