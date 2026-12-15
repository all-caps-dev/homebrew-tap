class Cheapshot < Formula
  desc "On-device screenshot, video, and PDF OCR with redaction, for AI agents"
  homepage "https://github.com/all-caps-dev/cheapshot"
  url "https://github.com/all-caps-dev/cheapshot/releases/download/v0.7.1/cheapshot-v0.7.1-macos.zip"
  sha256 "1192dbc4fec67df4c35749283acd891a56ef6e8614a574a3c626c30915912573"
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
