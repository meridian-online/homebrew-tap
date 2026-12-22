class Finetype < Formula
  desc "Semantic type classifier for data profiling — detects data types from raw strings"
  homepage "https://meridian.online/docs/finetype"
  license "MIT"
  version "0.6.72"

  # Hard runtime dependency (choice 0100): profile + validate shell out
  # to the duckdb CLI for all CSV/Parquet ingestion.
  depends_on "duckdb"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.72/finetype-v0.6.72-aarch64-apple-darwin.tar.gz"
      sha256 "8871ce09884694dc6cbdcf04b1ef4225e90b361c7f19d9b8a85883044e10c5ae"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.72/finetype-v0.6.72-x86_64-apple-darwin.tar.gz"
      sha256 "4de93e95f4a4d5e2188d3550477749de98737d036b6c2fa3913f6700a8d96739"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.72/finetype-v0.6.72-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aabe099501ff8db70904882973ce761efe7aa8582bacdc18f01035f84a64ec34"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.72/finetype-v0.6.72-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f554a6bbc417cd822ab79784d98871159450402e646c98db88fc6767dbf30feb"
    end
  end

  def install
    bin.install "finetype"
  end

  test do
    assert_match "finetype", shell_output("#{bin}/finetype --version")
  end
end
