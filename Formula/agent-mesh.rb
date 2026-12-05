class AgentMesh < Formula
  desc "Local messaging between coding agents across harnesses"
  homepage "https://github.com/alpertarhan/agent-mesh"
  url "https://github.com/alpertarhan/agent-mesh/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "cb4a421ea85a0f2cef161660b251db091d975605f4291ef2caa39cd918fe4ab0"
  license "MIT"
  head "https://github.com/alpertarhan/agent-mesh.git", branch: "main"

  bottle do
    root_url "https://github.com/alpertarhan/homebrew-tap/releases/download/agent-mesh-0.10.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "44592df1c0d0ff8bf24d17c4215b3619ff5fcb1eebb9fb5875b437146254feb7"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0e1c4ddddc71204b978c9827eec86b82a423fb4ecf377b47844adb2191dd4de1"
    sha256 cellar: :any,                 x86_64_linux:  "5657d61246468bbbbeb28c3077228599c17146a21e90698a6e61d5bb1b75e6ab"
  end

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"agm"), "./cmd/agm"
    system "go", "build", *std_go_args(ldflags:, output: bin/"agm-studio"), "./cmd/agm-studio"
  end

  def caveats
    "Run `agm install` to set up (or update) the harness integrations."
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agm version").strip
    assert_match "not installed", shell_output("#{bin}/agm status")
  end
end
