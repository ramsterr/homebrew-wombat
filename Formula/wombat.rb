class Wombat < Formula
  desc "A lightweight coding agent for the terminal"
  homepage "https://github.com/ramsterr/Wombat"
  url "https://raw.githubusercontent.com/ramsterr/Wombat/1deaddfaf738eec8e2eeb8b84a987c62ee5e81b7/update.sh"
  version "0.3.0"
  sha256 "649c7aeae0cd494b6a12ecd7c48702f53fb33da85a7482f9a01be54d045fe54b"
  license "MIT"

  depends_on "go" => :build
  depends_on "node"

  def install
    ENV["WOMBAT_REPO"] = "https://github.com/ramsterr/Wombat.git"
    ENV["WOMBAT_REF"] = "main"
    ENV["WOMBAT_SRC"] = buildpath/"src"
    ENV["WOMBAT_BIN_DIR"] = buildpath/"out/bin"
    ENV["WOMBAT_HOME"] = buildpath/"out/home"
    ENV["WOMBAT_SKIP_PATH_CHECK"] = "1"
    ENV["GOCACHE"] = buildpath/".cache/go-build"
    ENV["GOMODCACHE"] = buildpath/".cache/go-mod"
    ENV["GOTELEMETRY"] = "off"
    ENV["npm_config_cache"] = buildpath/".cache/npm"
    system "sh", "update.sh"
    bin.install "out/bin/wombat"
    (share/"wombat/tui").install "out/home/ui/app.mjs"
    (share/"wombat/native").install Dir["out/home/native/*"]
  end

  def caveats
    <<~EOS
      Wombat is built from the current main branch when Homebrew installs it,
      so this formula ships the same opentui frontend as update.sh. Run
      `brew reinstall wombat` to rebuild from the latest main.
    EOS
  end

  test do
    assert_match "wombat ", shell_output("#{bin}/wombat version")
  end
end
