class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "c1374e8b791769990dabd62963265bdf04c6124a4b448ba8764dd3aee91758bc"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.0.3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6a880a1772dc05a760192285f83d38373587d838b921073632299fc3dc8f4e3f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1c6f1176420b53bf8df32401c9839ca24ff6f10903aada5528721eb769e54658"
    sha256 cellar: :any,                 x86_64_linux:  "2519828b21ec4119cdc56d73c81d79293e536aced57263d5b7c0275f896e6392"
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
