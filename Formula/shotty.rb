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
  # Uncomment when v0.1.0 is tagged. Compute sha256 with:
  #   curl -L https://codeberg.org/filipsalo/shotty/archive/v0.1.0.tar.gz | shasum -a 256
  url "https://codeberg.org/filipsalo/shotty/archive/v0.1.1.tar.gz"
  sha256 "9f7346073001b62cf9e7a92a0ce25de256e730eb04dae1361e82be7f8518dde2"
  license "MIT"
  head "https://codeberg.org/filipsalo/shotty.git", branch: "main"

  depends_on macos: :tahoe # macOS 26+, matching Package.swift

  def install
    (buildpath/"VERSION").write "v#{version}"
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
