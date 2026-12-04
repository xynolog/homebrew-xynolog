class Xynolog < Formula
  desc "Command-line tool for running and managing local Xynolog stacks"
  homepage "https://github.com/xynolog/cli"
  url "https://github.com/xynolog/cli.git",
      tag:      "v26.12.0",
      revision: "d45a2c1a011b968dd78f4bdc4e72adce8663fc34"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on "git"

  def install
    ldflags = "-s -w " \
              "-X github.com/xynolog/cli/internal/launcher.BuildVersion=#{version} " \
              "-X github.com/xynolog/cli/internal/launcher.BuildCommit=#{stable.specs[:revision]} " \
              "-X github.com/xynolog/cli/internal/launcher.BuildDate=homebrew"
    system "go", "build", *std_go_args(ldflags:), "./cmd/xynolog"
  end

  test do
    assert_equal "xynolog #{version} (commit #{stable.specs[:revision]}, built homebrew)",
                 shell_output("#{bin}/xynolog --version").strip
  end
end
