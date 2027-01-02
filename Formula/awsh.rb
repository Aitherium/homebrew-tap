class Awsh < Formula
  include Language::Python::Virtualenv

  desc "Personal AI agent CLI/TUI for AitherOS"
  homepage "https://aitherium.com"
  url "https://github.com/Aitherium/awsh/releases/download/v4.6.9/awsh_tui-4.6.9.tar.gz"
  sha256 "e0bdb59d40e235a9028d4adc863b7fc67bed94b2067e2e2fc69f88842b13f7e4"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "awsh", shell_output("#{bin}/awsh --help")
  end
end
