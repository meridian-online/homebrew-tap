class Finetype < Formula
  desc "Semantic type classifier for data profiling — detects data types from raw strings"
  homepage "https://meridian.online/docs/finetype"
  license "MIT"
  version "0.6.71"

  # Hard runtime dependency (choice 0100): profile + validate shell out
  # to the duckdb CLI for all CSV/Parquet ingestion.
  depends_on "duckdb"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.71/finetype-v0.6.71-aarch64-apple-darwin.tar.gz"
      sha256 "cc66d56265e5b1f0dbb498bc7393f42cc631996f777866cb08a05be85932610b"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.71/finetype-v0.6.71-x86_64-apple-darwin.tar.gz"
      sha256 "997458ceaf3d0f9214c84178b26ade2dc5455b3487a2a91ca37db7ce71ffe82c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.71/finetype-v0.6.71-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2796333d4a116466976d0124e3d3c4a831281d05142e4f9ad6b78fc605bdb19f"
    else
      url "https://github.com/meridian-online/finetype/releases/download/v0.6.71/finetype-v0.6.71-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4fe7c6d400b3a6e9a01c2ffb2252d39083171954322ef2a89e82789df0d01693"
    end
  end

  def install
    bin.install "finetype"
  end

  test do
    assert_match "finetype", shell_output("#{bin}/finetype --version")
  end
end
