# This file is automatically updated by goreleaser on new releases.
# To install: brew install TangoEnSkai/tap/committer-go
class CommitterGo < Formula
  desc "Conventional Commits message validator with AI support"
  homepage "https://github.com/TangoEnSkai/committer-go"
  version "0.0.0-placeholder"

  on_macos do
    on_arm do
      url "https://github.com/TangoEnSkai/committer-go/releases/download/v0.0.0/committer-go_darwin_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/TangoEnSkai/committer-go/releases/download/v0.0.0/committer-go_darwin_amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "committer"
  end

  test do
    assert_match "conventional", shell_output("#{bin}/committer --help")
  end
end
