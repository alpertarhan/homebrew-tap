class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "82f12b1c6b877f10e5b83fe735287c8e2bc9374d81e5d36c2109a26aa21dda3b"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.0.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3fa484317a6ee0efa2c2161d7c151dd1491bbc9f704c58bf707934e83b3127d8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d5767a8922b0c4757c4acb11d3ec66785008f7119fceaf79043823473ba53462"
    sha256 cellar: :any,                 x86_64_linux:  "e1c2ca0e8283907bdb2b46998312c73c18bd419c8c98e9ef978e843aea7abce1"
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
