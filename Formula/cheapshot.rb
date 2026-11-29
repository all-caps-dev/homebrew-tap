class Cheapshot < Formula
  desc "On-device screenshot, video, and PDF OCR with redaction, for AI agents"
  homepage "https://github.com/all-caps-dev/cheapshot"
  url "https://github.com/all-caps-dev/cheapshot/releases/download/v0.6.5/cheapshot-v0.6.5-macos.zip"
  sha256 "f5328037768351a3d56d119b8d2283a7f0433337b1a5c0084cca13521896c2e7"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "cheapshot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cheapshot --version")
  end
end
