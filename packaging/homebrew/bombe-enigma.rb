class BombeEnigma < Formula
  include Language::Python::Virtualenv

  desc "Enigma and the Turing-Welchman bombe that broke it"
  homepage "https://github.com/glime32/bombe-enigma"
  url "https://github.com/glime32/bombe-enigma/releases/download/v1.0.1/bombe-enigma-1.0.1.tar.gz"
  sha256 "537bbab6e2dbb33972ffe181925ea8e59ccd366a98082ace733b87af45baba00"
  license "MIT"

  depends_on "numpy"
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "BDZGO", shell_output("#{bin}/bombe-enigma chiffrer AAAAA")
  end
end
