class Finetype < Formula
  desc "Semantic type classifier for data profiling — detects data types from raw strings"
  homepage "https://meridian.online/docs/finetype"
  license "MIT"
  version "0.6.69"

  # Hard runtime dependency (choice 0100): profile + validate shell out
  # to the duckdb CLI for all CSV/Parquet ingestion.
  depends_on "duckdb"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.69/finetype-v0.6.69-aarch64-apple-darwin.tar.gz"
      sha256 "290520d522dcd0ce8a744aff4ec3dbfa646c0e34cd19292abe65e28e928a0242"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.69/finetype-v0.6.69-x86_64-apple-darwin.tar.gz"
      sha256 "6934e5fc1b2540e8899fa533d3b3a160c706c97595cfa9e09a010feaf7baab59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.69/finetype-v0.6.69-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0461f1c235bdb9d3c70a6a16a52a862775e30898187a14260100764e973b04e0"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.69/finetype-v0.6.69-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cbedcf161fdfb22f8eb9b20ad16aeab33e6c716f0f8f269dff81d15268ccacdd"
    end
  end

  def install
    bin.install "finetype"
  end

  test do
    assert_match "finetype", shell_output("#{bin}/finetype --version")
  end
end
