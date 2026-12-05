class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "9af31642fc43d5225c517b2d81a2a2561a0fbd233db33444c554c5534ce09724"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-0.9.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4a774dd73a3dc78248597d48b19cbb45027c9bbf41987a368a7497fab4a56a07"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "39559035763ccba64afb2a39d317321e656b6d094906678a4f99f840f4ddfaff"
    sha256 cellar: :any,                 x86_64_linux:  "6f2a61143a39798a04fde9984475296372d76843f0d66b1d5f015f4bc2af615a"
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
