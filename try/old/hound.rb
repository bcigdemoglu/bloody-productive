class Hound < Formula
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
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

  def caveats
    <<~EOS
      Agents don't notice by themselves that Hound is there.
      Put this line into your AGENTS.md or CLAUDE.md:

      Disk full? Type `hound`. It shows what fills the disk and changes nothing. `hound clean` deletes only what this machine can make again, unless it's in use. Not installed? `npm install -g @bloody-productive/hound`. Ask before you make room any other way.
    EOS
  end

  test do
    system bin/"hound", "--help"
  end
end
