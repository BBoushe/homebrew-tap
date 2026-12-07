class Tt < Formula
  desc "Terminal timers that live in your Mac's menu bar"
  homepage "https://github.com/BBoushe/tt"
  url "https://github.com/BBoushe/tt/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9cb1d5f4cfb60b6dd0d3f994538b7150683097452abe2aacd372edeb1f42c648"
  license "MIT"
  head "https://github.com/BBoushe/tt.git", branch: "main"

  depends_on "go" => :build
  depends_on macos: :ventura

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "orange", shell_output("#{bin}/tt colors")
    assert_match "usage", shell_output("#{bin}/tt 2>&1", 1)
  end
end
