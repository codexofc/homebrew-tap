class Kept < Formula
  desc "Local memory for coding agents, finds the note that answers"
  homepage "https://github.com/codexofc/kept"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/codexofc/kept/releases/download/v0.8.0/kept-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "cf4b20d40e4f9ba0a00d2b808a7f9b8d4aa6ffb0b296df3d3bf32d0b78bb8ea6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codexofc/kept/releases/download/v0.8.0/kept-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88ea6515410ad85704d6b6f1353399a33b59d98731335d090cb159aac79fc6bf"
    end
    on_intel do
      url "https://github.com/codexofc/kept/releases/download/v0.8.0/kept-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1b9211c0a1a089a5e6a551b7edc1dc1890e93bffeb87209f75a66e6ecf57bee"
    end
  end

  def install
    bin.install "kept"
  end

  def caveats
    <<~EOS
      Run `kept init`: it downloads the search model once and connects the coding
      agents installed on this machine. If you come from 0.7, run `kept import` too.
    EOS
  end

  test do
    assert_match "kept 0.8.0", shell_output("#{bin}/kept version")
  end
end
