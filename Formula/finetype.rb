class Finetype < Formula
  desc "Semantic type classifier for data profiling — detects data types from raw strings"
  homepage "https://meridian.online/docs/finetype"
  license "MIT"
  version "0.6.70"

  # Hard runtime dependency (choice 0100): profile + validate shell out
  # to the duckdb CLI for all CSV/Parquet ingestion.
  depends_on "duckdb"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.70/finetype-v0.6.70-aarch64-apple-darwin.tar.gz"
      sha256 "08cd9617c3f3da01e9860e0cb9394c64c121adab91c62dbd904abb7d69b505a1"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.70/finetype-v0.6.70-x86_64-apple-darwin.tar.gz"
      sha256 "28c4ca5f412f863a69d6e88f4c1d8bfd7366b31878f68d3e9b1e17107b8afdc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.70/finetype-v0.6.70-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "446bae296a8eb40bf63deea2235671023935b078d67c71ce534503aea7613959"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.70/finetype-v0.6.70-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5d758fb99c2459efb7bb2c14afb4e12019212c145b4c0157ab3da3f3cd841ee"
    end
  end

  def install
    bin.install "finetype"
  end

  test do
    assert_match "finetype", shell_output("#{bin}/finetype --version")
  end
end
