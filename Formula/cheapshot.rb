class Cheapshot < Formula
  desc "On-device screenshot, video, and PDF OCR with redaction, for AI agents"
  homepage "https://github.com/all-caps-dev/cheapshot"
  url "https://github.com/all-caps-dev/cheapshot/releases/download/v0.7.0/cheapshot-v0.7.0-macos.zip"
  sha256 "d11177d52407598763177779863485052ea69c6dd5d6b648ac90f0f55d2b1aee"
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
