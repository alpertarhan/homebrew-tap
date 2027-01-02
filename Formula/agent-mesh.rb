class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.8.0.tar.gz"
  sha256 "89d1c6299dbe4240e0330b151b2303cb4339dc2e08240e012e8c438346b39427"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.8.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "413c6ff37f248e0c39510a0e0dc4e354abc7995b8fc91e28127820d772a47c8c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8c3edcebd15f09a185000b3bf4bc4b9685cb277abe09baebb07c9391ecdc9418"
    sha256 cellar: :any,                 x86_64_linux:  "407cf82077e62bf96813447a0c067096d5e3b6d0ec908593b0027221a0a17242"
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
