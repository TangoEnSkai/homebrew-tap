# There is no tagged release yet, so this builds the current source.
# GoReleaser replaces this file when committer-go publishes a release.
class CommitterGo < Formula
  desc "Conventional Commits message validator with AI support"
  homepage "https://github.com/TangoEnSkai/committer-go"
  license "MIT"
  head "https://github.com/TangoEnSkai/committer-go.git", branch: "master"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"committer"), "./cmd/committer"
  end

  test do
    system bin/"committer", "lint", "feat: test brew install"
    shell_output("#{bin}/committer lint 'not conventional'", 1)
  end
end
