class Elisapkg < Formula
  desc "Package manager for the Elisa programming language"
  homepage "https://github.com/torarinvik/elisa-pkg"
  url "https://github.com/torarinvik/elisa-pkg/releases/download/v0.1.0/elisapkg-0.1.0-darwin-arm64.tar.gz"
  sha256 "1d7f50d42a49a312e02d89618e0ae98d54c1c64f68c8392a4edfdf8c663768e6"
  license "0BSD"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "elisapkg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/elisapkg --version")
  end
end
