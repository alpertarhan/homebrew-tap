class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "cb4a421ea85a0f2cef161660b251db091d975605f4291ef2caa39cd918fe4ab0"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"agm"), "./cmd/agm"
    system "go", "build", *std_go_args(ldflags:, output: bin/"agm-studio"), "./cmd/agm-studio"
  end

  def caveats
    "Run `agm install` to set up (or update) the harness integrations."
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agm version").strip
    assert_match "not installed", shell_output("#{bin}/agm status")
  end
end
