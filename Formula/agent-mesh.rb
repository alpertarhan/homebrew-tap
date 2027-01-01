class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.7.1.tar.gz"
  sha256 "282f000fe5bc8f93eb4ad3f5f6e74514c4784a9426b40d24d0a54643f5257b32"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.7.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f4bc55d280587d455052c6f3768a11ede89068626cb81bb1952d46716dce7ba7"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "347914d24fa53436626e455b634927d3ef5f3dca53132d20419788b472e545b5"
    sha256 cellar: :any,                 x86_64_linux:  "ecc63d9794f66c181035061e94c6861747e860bb799b6eb1b6a27bbb51327c66"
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
