# Homebrew formula for Shotty.
#
# This file is the canonical source. The actual tap lives at
# codeberg.org/filipsalo/homebrew-shotty — copy this file into that
# repo's Formula/ directory whenever it changes.
#
# Local users install via:
#   brew tap filipsalo/shotty https://codeberg.org/filipsalo/homebrew-shotty
#   brew install shotty
#
# Or directly from HEAD before a tag exists:
#   brew install --HEAD shotty

class Shotty < Formula
  desc "Polished terminal screenshots from any command's output"
  homepage "https://codeberg.org/filipsalo/shotty"
  license "MIT"
  head "https://codeberg.org/filipsalo/shotty.git", branch: "main"

  # Uncomment when v0.1.0 is tagged. Compute sha256 with:
  #   curl -L https://codeberg.org/filipsalo/shotty/archive/v0.1.0.tar.gz | shasum -a 256
  url "https://codeberg.org/filipsalo/shotty/archive/v0.1.0.tar.gz"
  sha256 "459a8ab6d34bb42bbb6ce75d3539c7ca9cacf6c4dc0eec4db3354c137876616a"

  depends_on :macos
  depends_on macos: :tahoe # macOS 26+, matching Package.swift

  def install
    # --disable-sandbox lets SwiftPM fetch dependencies (ArgumentParser,
    # TOMLKit) during the build. Standard Homebrew pattern for Swift CLIs.
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/shotty"
  end

  test do
    # --version succeeds and prints a sensible string. The GenerateVersion
    # plugin produces either "vN.M.P (abc1234)" for tagged builds or just
    # "abc1234" for untagged.
    assert_match(/\S+/, shell_output("#{bin}/shotty --version"))
  end
end
