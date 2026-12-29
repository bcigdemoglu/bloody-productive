class Hound < Formula
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
  homepage "https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md"
  version "VERSION"
  license "MIT"

  on_macos do
    url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-vVERSION/hound-Darwin-arm64"
    sha256 "hound-Darwin-arm64"
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-vVERSION/hound-Linux-x86_64"
      sha256 "hound-Linux-x86_64"
    end
    on_arm do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-vVERSION/hound-Linux-aarch64"
      sha256 "hound-Linux-aarch64"
    end
  end

  def install
    bin.install Dir["hound-*"].first => "hound"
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
