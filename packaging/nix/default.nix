{ lib, python3Packages, fetchurl }:

python3Packages.buildPythonApplication rec {
  pname = "bombe-enigma";
  version = "1.0.1";
  pyproject = true;

  src = fetchurl {
    url = "https://github.com/glime32/bombe-enigma/releases/download/v${version}/bombe-enigma-${version}.tar.gz";
    sha256 = "537bbab6e2dbb33972ffe181925ea8e59ccd366a98082ace733b87af45baba00";
  };

  build-system = [ python3Packages.setuptools ];
  dependencies = [ python3Packages.numpy ];

  checkPhase = ''
    runHook preCheck
    python tests.py
    runHook postCheck
  '';

  meta = {
    description = "Enigma and the Turing-Welchman bombe that broke it";
    homepage = "https://github.com/glime32/bombe-enigma";
    license = lib.licenses.mit;
    mainProgram = "bombe-enigma";
  };
}
