class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "1aaa2ac91c0ba2a75de184d1a78a5c5f58d921cd01f8c0ab368d4df7d8491093"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.5.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e0cfe1fd96a92009b16537914e835772059185e990e3addf71e5ae894bc6b77a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d2b9a38b3eeaee7a34c9295475de9d81be4403471fd726a7b91b8c67119ee393"
    sha256 cellar: :any,                 x86_64_linux:  "ada806e00b825ac717e044c886a6e0bca9105ef9ca213d8ddbd77d85708e5421"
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
