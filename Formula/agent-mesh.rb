class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "3c1f5d5d3265713e2e4b80e970be2e3641102ce0ae92785080d7fec70ceea039"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3203d42e90c4cdef6f471f68b41c3eb55e73bc64704ab807fb56cb89d1506e8e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "267f855ad0d503aac4dccc733994d8a773d013b923ec39a4afdb3c2b216995c9"
    sha256 cellar: :any,                 x86_64_linux:  "bce8300085137cf1134f0b7628ea8a137ef6e2c934dd6ac91b49c4c3784f0f0f"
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
