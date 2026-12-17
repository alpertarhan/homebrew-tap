class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.5.1.tar.gz"
  sha256 "7e3986d2ad040e207d36508d098e1f4be9cacacb4cc5fcc3fcd199aa59bf4c3d"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.5.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1426697fff2f70a09e658e0cfb5d43d99917036277c577b66f9378fd0817bbe5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "21c5c7d8eb803df38e1ef45acc48110e1dade6c0af1b4ed99b3c7df8afdd69ef"
    sha256 cellar: :any,                 x86_64_linux:  "ead9bb1985a321535ac7515554370f09381cab515a6eeb88daa84e5cd5685b12"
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
