# Made by scripts/formula of lumicore-cli. Each release replaces this file, so change it there.
class Lumicore < Formula
  desc "Control and set up Lumicore LED controllers"
  homepage "https://github.com/andyshinn/lumicore-cli"
  license "MIT"

  head do
    url "https://github.com/andyshinn/lumicore-cli.git", branch: "main"

    depends_on "go" => :build
  end

  def install
    if build.head?
      ENV["CGO_ENABLED"] = "0"
      ldflags = "-X main.version=#{version} -X main.commit=#{Utils.git_head} -X main.date=#{time.iso8601}"
      system "go", "build", *std_go_args(ldflags:), "./cmd/lumicore"
    else
      bin.install "lumicore"
      prefix.install "THIRD_PARTY_LICENSES.txt"
    end
    generate_completions_from_executable(bin/"lumicore", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumicore version")
  end
end
