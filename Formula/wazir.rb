class Wazir < Formula
  desc "Host-native engineering OS kit for AI coding agents"
  homepage "https://github.com/MohamedAbdallah-14/Wazir"
  url "https://registry.npmjs.org/@wazir-dev/cli/-/cli-#{version}.tgz"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/wazir"
  end

  test do
    assert_match "wazir", shell_output("#{bin}/wazir --version")
  end
end
