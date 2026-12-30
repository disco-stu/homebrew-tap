class SplashTop < Formula
  desc "Real-time ncurses monitor for the local Splash LLM server"
  homepage "https://github.com/disco-stu/splash-top"
  url "https://github.com/disco-stu/splash-top/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "125b43154821407f0a1ef3350476a3d040029302f66fa1ff421283e9e6d692b8"
  license "MIT"
  head "https://github.com/disco-stu/splash-top.git", branch: "main"

  depends_on "python@3.13"

  def install
    # The stable tarball extracts into splash-top-<version>/, a --HEAD
    # checkout puts the script in the repository root.
    src = File.exist?("splash-top") ? "splash-top" : "splash-top-#{version}/splash-top"
    bin.install src
    # Point the shebang at Homebrew's Python so the script does not depend
    # on a system Python being present.
    inreplace bin/"splash-top", "#!/usr/bin/env python3",
              "#!#{Formula["python@3.13"].opt_libexec}/bin/python3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/splash-top --version")
  end
end
