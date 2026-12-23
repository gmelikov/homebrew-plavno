class Plavno < Formula
  desc "Terminal music player with service waves and library shuffle"
  homepage "https://github.com/gmelikov/plavno"
  version "0.5.0"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/gmelikov/plavno/releases/download/v0.5.0/plavno-0.5.0-macos-aarch64.tar.gz"
      sha256 "bce010c0ec0ecc59669cef2bfaeb62e927cbbfdc784c39f07b5a1ed08c3a4ffb"
    end

    on_intel do
      url "https://github.com/gmelikov/plavno/releases/download/v0.5.0/plavno-0.5.0-macos-x86_64.tar.gz"
      sha256 "ecba5d91afb8978f5b233f3a57444d597f0c95136fdeb520cc4292c808609001"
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
