class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "9718cb262e21900a7c20812fdb22441a2f5178e2494f38394a6ed49b66fb7644"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.1.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8bf2c9e92c484abbfb07d4bcf72d32e5178ae999178baa48846433ab687b2b24"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4c9301ccb0b606ee965d2cb9b7d0c4aa20910d0043998daf14560a93ed2d5c1f"
    sha256 cellar: :any,                 x86_64_linux:  "3b11bec37834769c5ea17b8c045926f39fd5fd32c3a2726b2722a6c7283a3361"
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
