# Source formula until the first tagged Wurk release.
# GoReleaser overwrites this file with a bottled formula on each vX.Y.Z tag.
class Wurk < Formula
  desc "A tiny work journal for your terminal"
  homepage "https://github.com/archietype/wurk"
  url "https://github.com/archietype/wurk/archive/refs/heads/main.tar.gz"
  version "0.0.0-dev"
  license "MIT"
  head "https://github.com/archietype/wurk.git", branch: "main"

  depends_on "go" => :build

  def install
    version_str = if build.head?
      "head"
    else
      version.to_s
    end
    ldflags = %W[
      -s -w
      -X github.com/archietype/wurk/internal/version.Version=#{version_str}
      -X github.com/archietype/wurk/internal/version.Commit=homebrew
      -X github.com/archietype/wurk/internal/version.Date=#{Time.now.utc.iso8601}
    ]
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/wurk"
  end

  test do
    assert_match "wurk version", shell_output("#{bin}/wurk --version")
  end
end
