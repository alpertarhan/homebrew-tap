class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "7723f68aef703018eea873315b67275ace24d2beb3f22b3d369cb24ac56fe64c"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.2.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "32f4e6e21c2c63bfb7eb5f9e08e35c7784add9ca88f59d19b4f13b32465d958d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "392969dc549a91e643149e9bf4c90d5dd2ca8819bd1b14e10c0fcdd8caa55ac5"
    sha256 cellar: :any,                 x86_64_linux:  "1efecc42907c3d2c1328e3a2303b0bb43fb6ab0412081afeec477d011276c04f"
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
