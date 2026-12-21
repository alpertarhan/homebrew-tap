class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.6.0.tar.gz"
  sha256 "410ba99cbd8d9359ec6d856f18b0276180ac255b5f005c9b4b683b1f169ffd97"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.6.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "21472700ba9f8615f0addb110fa4d998b9b06f95229e346629711bb6eff3b1b6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c4eb36db10fddf623e48d739f112de281b3f70a3a7ce87bd2b97bdf30b9c8f69"
    sha256 cellar: :any,                 x86_64_linux:  "e3f35255ac1b1d489fa286e9e85bc42f50c0e952ce8cb0c30e551c05d2438db9"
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
