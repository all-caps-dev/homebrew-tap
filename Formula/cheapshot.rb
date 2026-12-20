class Cheapshot < Formula
  desc "On-device screenshot, video, and PDF OCR with redaction, for AI agents"
  homepage "https://github.com/all-caps-dev/cheapshot"
  url "https://github.com/all-caps-dev/cheapshot/releases/download/v0.7.2/cheapshot-v0.7.2-macos.zip"
  sha256 "0d3fde2fc42f5fe8771ed460f8a7cfb13af80020dcdb6d87ccf341edac2d8ab2"
  license "MIT"

  depends_on "jq"
  depends_on macos: :ventura

  def install
    bin.install "cheapshot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cheapshot --version")
  end
end
