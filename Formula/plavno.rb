class Plavno < Formula
  desc "Terminal music player with service waves and library shuffle"
  homepage "https://github.com/gmelikov/plavno"
  version "0.4.5"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/gmelikov/plavno/releases/download/v0.4.5/plavno-0.4.5-macos-aarch64.tar.gz"
      sha256 "988260ca020be91a0fe7ea91b02ce300636c28530b6202a63f84d2a772226fac"
    end

    on_intel do
      url "https://github.com/gmelikov/plavno/releases/download/v0.4.5/plavno-0.4.5-macos-x86_64.tar.gz"
      sha256 "2ece51602cd8e0b8db7ef4a83ced99c3bb7409d44606df5f0ee4e89d4b08d0af"
    end
  end

  def install
    bin.install "plavno", "plavno-spotify"
  end

  def caveats
    <<~EOS
      Install yt-dlp with `brew install yt-dlp` for YouTube playback.
      Install ffmpeg with `brew install ffmpeg` for HLS playback.
      Browser-based sign-in needs Chrome or Chromium.
      The prebuilt binaries are tested on macOS 15.
    EOS
  end

  test do
    assert_match "plavno #{version}", shell_output("#{bin}/plavno --version")
    assert_match "plavno --source SOURCE", shell_output("#{bin}/plavno --help")
    assert_match '"error":', pipe_output("#{bin}/plavno-spotify", "{}\n", 0)
  end
end
