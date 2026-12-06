class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "1c7cfb1988532a524a4728720d7555470303847e28d47fa3253c3cde5bfcef97"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-1.0.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c05e5243c9f3f7fb371bbcc6bc14682fff0281502a6a108a03be86dad3520f4a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6fdf9393a1154a7c6b6894a0d5f283214f16847dbee6b757244855598f8ecfe8"
    sha256 cellar: :any,                 x86_64_linux:  "99da173ee7785e090065c5699c4ad79488af5a5d9bb48c874ecf06ebc54d619b"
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
