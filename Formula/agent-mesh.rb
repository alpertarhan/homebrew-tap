class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "708ea2cabe1d1f67da36f42501efb147966feff7672e1948b9a5826bf5778b8e"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.4.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "71d701ce4e43bcfa8f36b73e18f95632c218107c169fc36d13c56e3366136471"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3393063cb95f798708ae899dff32618312f32ed0d0b35cae0f9a582e8279aa68"
    sha256 cellar: :any,                 x86_64_linux:  "44deba495390c0a513fd935a7a2b50b9489c8d9f3ae01b44a75340ffed365d67"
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
