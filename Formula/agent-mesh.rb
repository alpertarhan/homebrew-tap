class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "269bea8e7a2a9219bfc72b29351a11a6a3db6a8dff780b07b162747e3b86ee09"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a6db94892600d12ce987c2fc0ddee0cf67b70944620aae6bc57d03b2db205f44"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "39d1777452b6a46fe03635c944fbe1292dee483825110e8545f56fb583621f10"
    sha256 cellar: :any,                 x86_64_linux:  "9677939ca4211d83d04976417c1e50ede4d685dd0302b73649ecec51e2eecb0e"
  end

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"agm"), "./cmd/agm"
  end

  def caveats
    "Run `agm install` to set up (or update) the harness integrations."
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agm version").strip
    assert_match "not installed", shell_output("#{bin}/agm status")
  end
end
