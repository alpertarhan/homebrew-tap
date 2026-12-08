class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "3833dce7a3b5c4875021658f2ea39c581c5490804731675f1c8821a3f540fe16"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fefcfc82d4eab69d9c0327a65e43c9498f94ce6e6ec8c650bc9292339df3fc16"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9f6f719b76405cd0a88cc8de1415fd9bf5f7692f9461a72026793f6fe5b1bde9"
    sha256 cellar: :any,                 x86_64_linux:  "73d6ec070df4d697e7965eaef5e87aaa6752d94d483ca23811b8659b2bc728d0"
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
