class Hound < Formula
  desc "Makes room on a full disk, and never takes what can't be made again"
  homepage "https://github.com/bcigdemoglu/bloody-productive/blob/main/Hound.md"
  url "https://github.com/bcigdemoglu/bloody-productive/releases/download/hound-vVERSION/hound-Darwin-arm64"
  version "VERSION"
  sha256 "SHA256"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  on_macos do
    depends_on macos: :sequoia
  end

  def install
    bin.install "hound-Darwin-arm64" => "hound"
  end

  test do
    system bin/"hound", "--help"
  end
end
