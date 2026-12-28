class SplashTop < Formula
  desc "Real-time ncurses monitor for the local Splash LLM server"
  homepage "https://github.com/disco-stu/splash-top"
  url "https://github.com/disco-stu/splash-top/releases/download/v0.1.0/splash-top-0.1.0.tar.gz"
  sha256 "61f513aa08ecd043e2699867b796b7bc421dd7419f0a84299d7f28cb160dd442"
  license "MIT"
  head "https://github.com/disco-stu/splash-top.git", branch: "main"

  depends_on "python@3.13"

  def install
    bin.install "splash-top"
    # Point the shebang at Homebrew's Python so the script does not depend
    # on a system Python being present.
    inreplace bin/"splash-top", "#!/usr/bin/env python3",
              "#!#{Formula["python@3.13"].opt_libexec}/bin/python3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/splash-top --version")
  end
end
