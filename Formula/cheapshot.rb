class Cheapshot < Formula
  desc "On-device screenshot, video, and PDF OCR with redaction, for AI agents"
  homepage "https://github.com/all-caps-dev/cheapshot"
  url "https://github.com/all-caps-dev/cheapshot/releases/download/v0.6.6/cheapshot-v0.6.6-macos.zip"
  sha256 "08eaeece12b9facd8cf436f48f4b2e35ac76d92af9c9058278637489f6c13b78"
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
