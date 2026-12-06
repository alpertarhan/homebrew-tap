class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "545ec7b2794b33adf6eb7a2eef6d819f6639684d7c6dc829182c0affeb550e67"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.0.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0d7f3dfbefa3ac227dd4e830b3967d3a602b196905bc6f90e592c1c0c98e6237"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "711c9467fd450018d9f58da6157f007cc671218a7a5bff40da8c20b00f0038f1"
    sha256 cellar: :any,                 x86_64_linux:  "e720811ea25736ee616c9cdb57a1e3a88451e8e57ce0f53602b57601e8e85034"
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
  end
end
