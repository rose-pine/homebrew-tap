class Bloom < Formula
  desc "Generate Rosé Pine themes"
  homepage "https://github.com/rose-pine/rose-pine-bloom"
  url "https://github.com/rose-pine/rose-pine-bloom/archive/refs/tags/v4.1.0.tar.gz"
  sha256 "2d2bcba46630ea2593358f89cf590708f22ea5d4468b23336d72820ed4d13ccc"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X github.com/rose-pine/rose-pine-bloom/cmd.version=#{version}", output: bin/"bloom"), "."
    generate_completions_from_executable(bin/"bloom", "completion")
  end

  test do
    assert_match "bloom", shell_output("#{bin}/bloom --help")
  end
end
