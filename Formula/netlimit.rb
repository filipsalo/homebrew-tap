# Homebrew formula for netlimit.
#
# Install via:
#   brew install filipsalo/tap/netlimit
#
# Or directly from HEAD before/between tags:
#   brew install --HEAD netlimit

class Netlimit < Formula
  desc "Make a program's outbound connections fail, hang, or resolve elsewhere"
  homepage "https://codeberg.org/filipsalo/netlimit"
  url "https://codeberg.org/filipsalo/netlimit/archive/v0.1.0.tar.gz"
  sha256 "babb7e0e3e6071e54765de50e1d770b235d3a2d2e7f1affee9e176f9d2c60975"
  license "MIT"
  head "https://codeberg.org/filipsalo/netlimit.git", branch: "main"

  def install
    # Builds the interposer library and installs bin/netlimit + lib/netlimit.*;
    # the wrapper finds its library via ../lib.
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/netlimit --version")
    # The wrapper resolves its library (via ../lib) and launches a command.
    system bin/"netlimit", "-d", "1.2.3.4", "--", "true"
  end
end
