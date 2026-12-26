# Homebrew formula for AitherADK — distributed via the Aitherium tap.
#
#   brew tap aitherium/tap && brew install awdk
#
# NOT homebrew-core: their acceptable-formulae policy requires an open-source
# license and this is Business Source License 1.1. A tap is the correct venue,
# not a fallback.
#
# The `resource` blocks below are the WHOLE dependency closure, generated from a
# resolved lockfile with each sdist's real PyPI sha256 — not just the direct
# deps. `virtualenv_install_with_resources` installs ONLY what is declared here,
# so a missing transitive dep is not a warning, it is an ImportError on first
# run. This formula shipped with 4 of 25 for months while looking complete.
# Regenerate with `brew update-python-resources AitherAdk` (macOS/Linux), or
# `uv pip compile` plus the PyPI JSON API.

# The class name is DERIVED FROM THE FILENAME by Homebrew: awdk.rb must
# declare `Awdk`. It said `AitherAdk` -- residue from the distribution
# rename -- so `brew install aitherium/tap/awdk` could not even LOAD the
# formula. That nobody ever hit it is the tell: this formula had never
# been installed by anyone.
#
# Re-applied 2026-08-23 after I reverted it myself: a later PR was built
# from a copy of develop taken BEFORE the rename landed, so it silently
# restored the broken name. awgit's shrink guard cannot see that class of
# overwrite -- nothing shrank, one line changed back -- so the only defence
# is re-reading the base immediately before staging, not once per session.
class Awdk < Formula
  include Language::Python::Virtualenv

  desc "Agent Development Kit for AitherOS — build AI agent fleets with any LLM"
  homepage "https://aitherium.com"
  # The formula's own digest below is a placeholder token between a
  # version bump and its publish, by design: the digest is of the PyPI sdist, which
  # does not exist until .github/workflows/pypi-publish.yml uploads it. That
  # workflow's "Fill the brew sha256 from the published sdist" step then commits the
  # real digest (packaging/sync_versions.py --digests). Do not hand-edit it.
  url "https://files.pythonhosted.org/packages/source/a/awdk/awdk-4.2.10.tar.gz"
  sha256 "89c38b8649d3d1f2ff455e2c5ae9bb0084331a67e0001da860fbc8643811b139" # replaced after upload by pypi-publish.yml step "Fill the brew sha256 from the published sdist"; RH002 (check_adk_release_health.py) fails a release where it survives
  # SPDX. "Proprietary" is not an SPDX identifier and `brew audit` rejects it;
  # the LICENSE file is Business Source License 1.1.
  license "BUSL-1.1"

  depends_on "python@3.12"

  resource "aiosqlite" do
    url "https://files.pythonhosted.org/packages/4e/8a/64761f4005f17809769d23e518d915db74e6310474e733e3593cfc854ef1/aiosqlite-0.22.1.tar.gz"
    sha256 "043e0bd78d32888c0a9ca90fc788b38796843360c855a7262a532813133a0650"
  end

  resource "annotated-doc" do
    url "https://files.pythonhosted.org/packages/5a/8e/38aa427ed5402449e226975b649c5dc73ccadfefeb95e6aecb8f8ea4b6b6/annotated_doc-0.0.5.tar.gz"
    sha256 "c7e58ce09192557605d8bbd92836d7e1d520ac9580096042c0bfd197efacf1bb"
  end

  resource "annotated-types" do
    url "https://files.pythonhosted.org/packages/5f/56/a8120250d128bed162cd73c76d45f6ef9991f3e068f62a8ee060afa3104a/annotated_types-0.8.0.tar.gz"
    sha256 "13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/61/cc/a381afa6efea9f496eff839d4a6a1aed3bfafc7b3ab4b0d1b243a12573dd/anyio-4.14.2.tar.gz"
    sha256 "cfa139f3ed1a23ee8f88a145ddb5ac7605b8bbfd8592baacd7ce3d8bb4313c7f"
  end

  resource "awgit" do
    url "https://files.pythonhosted.org/packages/d1/bd/f073e8006ebbc354ded424180be2471f3f4c81a109532dde38c22d730ce2/awgit-1.14.3.tar.gz"
    sha256 "badad97a13664e4b98168b706893bb8031d422a889a5660b8c4e48ed2862cd11"
  end

  resource "awgraph" do
    url "https://files.pythonhosted.org/packages/99/cf/2bbef7941788d3ada1d4041825a8ec79bfb4a891e2f6346652b536fb6413/awgraph-1.4.22.tar.gz"
    sha256 "d81f161229d3e24d53a69bd7f5a520d1d4d0194e6941606fe0bc5e611903b168"
  end

  resource "awpredict" do
    url "https://files.pythonhosted.org/packages/c5/f4/3731d4a58c41d23d05828e7d78efe31b489a0f7b6c29a1a705efd7c1443d/awpredict-0.3.1.tar.gz"
    sha256 "9eea3611db295867d260ae560f6ca46b6a6f8810a40ba400fb447268346e6cfb"
  end

  resource "awrelay" do
    url "https://files.pythonhosted.org/packages/60/66/84b0ce263deb9890479013289136d42937a98db5ad4af249a7c0c47a506e/awrelay-0.5.4.tar.gz"
    sha256 "9e951c5640561d42d35e5148c899e082ce6bae28604078dcdae12a84a9b49898"
  end

  resource "awreport" do
    url "https://files.pythonhosted.org/packages/05/d4/8a444fb959e4b7b463570bf2ee3f0f439be6f76e40df63c03920db35290d/awreport-0.2.1.tar.gz"
    sha256 "f8ce2a4b9644d6febeda37592f48fd2704c96da46fa75bf2a2fd8113c5a1e298"
  end

  resource "awsettings" do
    url "https://files.pythonhosted.org/packages/43/61/235fca7aed1abafff0b6d011c5e19f8756e9182b12942c49a1a96464d876/awsettings-0.3.16.tar.gz"
    sha256 "677cb036980fd73ef8c0a2110d40dc837805758a27fbd67c9e23873502262002"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/a3/c2/24167ea9858356b47a87a50d39908bfdb72ceeefe0041586e704e5376b3a/certifi-2026.7.22.tar.gz"
    sha256 "741e2c3b351ddf169a738da9f2c048608ff7f2c5cc02f1ebc6b118bb090d5d55"
  end

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/9e/ef/008a1939e372c06329a3fce4279c02f328488f3526744906eeec3da7ad5f/cffi-2.1.1.tar.gz"
    sha256 "dd31f52ea1086513bb9df30f8fcee9b8918323ae067a3d5b78bc826a000712be"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/76/d4/81420972a676e8ffea40450d8c8c92943e7218a78fe9b64359836cc9876b/click-8.4.2.tar.gz"
    sha256 "9a6cea6e60b17ebe0a44c5cc636d94f09bd66142c1cd7d8b4cd731c4917a15f6"
  end

  resource "cryptography" do
    url "https://files.pythonhosted.org/packages/e5/a7/3c9b78fd33e9c264b88fb9233dba784eb3516c892386b404f93e4cb5c68b/cryptography-51.0.1.tar.gz"
    sha256 "1f763c5bcb70bd3edcf94ba085ea576de3e1f8ca77703b7c06838a67762d7483"
  end

  resource "ddgs" do
    url "https://files.pythonhosted.org/packages/ec/c4/165b9b1581813063847349421c014a8ccc346222a58b3233ba168bf257c1/ddgs-9.16.1.tar.gz"
    sha256 "0cde5682e5801b838915bcb1d12ade8f2e1ec11763b88d0035a1faa0662b517a"
  end

  resource "fastapi" do
    url "https://files.pythonhosted.org/packages/8a/02/91e3416a8fdd715abb903a952a6bec7cdd8d14eed55d415fc8595524c319/fastapi-0.141.1.tar.gz"
    sha256 "e8822fc40db1e1858054d7a949a888695bc9bdce70139178e33bd2871a453ca1"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1"
  end

  resource "httpcore" do
    url "https://files.pythonhosted.org/packages/06/94/82699a10bca87a5556c9c59b5963f2d039dbd239f25bc2a63907a05a14cb/httpcore-1.0.9.tar.gz"
    sha256 "6e34463af53fd2ab5d807f399a9b45ea31c3dfa2276f15a2c3f00afff6e176e8"
  end

  resource "httptools" do
    url "https://files.pythonhosted.org/packages/43/e5/d471fcb0e14523fe1c3f4ba58ca52480e7bd70ad7109a3846bc75892f7fb/httptools-0.8.0.tar.gz"
    sha256 "6b2a32f18d97e16e90827d7a819ffa8dbd8cc245fc4e1fa9d1095b54ef4bd999"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/b1/df/48c586a5fe32a0f01324ee087459e112ebb7224f646c0b5023f5e79e9956/httpx-0.28.1.tar.gz"
    sha256 "75e98c5f16b0f35b567856f597f06ff2270a374470a5c2392242528e3e3e42fc"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/cd/63/9496c57188a2ee585e0f1db071d75089a11e98aa86eb99d9d7618fc1edce/idna-3.18.tar.gz"
    sha256 "ffb385a7e039654cef1ab9ef32c6fafe283c0c0467bba1d9029738ce4a14a848"
  end

  resource "jinja2" do
    url "https://files.pythonhosted.org/packages/df/bf/f7da0350254c0ed7c72f3e33cef02e048281fec7ecec5f032d4aac52226b/jinja2-3.1.6.tar.gz"
    sha256 "0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d"
  end

  resource "lxml" do
    url "https://files.pythonhosted.org/packages/7c/b6/bf9f4746ced527642368ca56a9afe7f8c640fbf672c0f3d64d90f3d4a11f/lxml-6.2.1.tar.gz"
    sha256 "6cb01e7459e7a99d0e446ef323ec4e2c50549407d606756d1ed5f3e0dc82b8c6"
  end

  resource "markupsafe" do
    url "https://files.pythonhosted.org/packages/7e/99/7690b6d4034fffd95959cbe0c02de8deb3098cc577c67bb6a24fe5d7caa7/markupsafe-3.0.3.tar.gz"
    sha256 "722695808f4b6457b320fdc131280796bdceb04ab50fe1795cd540799ebe1698"
  end

  resource "primp" do
    url "https://files.pythonhosted.org/packages/dc/3b/ea7bca81ffb7ceaa8135dd484f7ff07ae6bcc752a1c3d52287776796c962/primp-2.0.3.tar.gz"
    sha256 "eba62f77c7d185ebb49e51c530dbd30c34c2bf85b5d6173a8dab40bacefa7e21"
  end

  resource "ptyprocess" do
    url "https://files.pythonhosted.org/packages/20/e5/16ff212c1e452235a90aeb09066144d0c5a6a8c0834397e03f5224495c4e/ptyprocess-0.7.0.tar.gz"
    sha256 "5c5d0a3b48ceee0b48485e0c26037c0acd7d29765ca3fbb5cb3831d347423220"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/cb/27/eeb9f307bf07060f3d9f9aa0fb8c15b01bdfded0a941e4b2719c7f94cacd/pycparser-3.12.tar.gz"
    sha256 "f03387877eab82ce01bbdfd0ba7252ee55a90b1c708d5129e2ce915475cf1db6"
  end

  resource "pydantic" do
    url "https://files.pythonhosted.org/packages/18/a5/b60d21ac674192f8ab0ba4e9fd860690f9b4a6e51ca5df118733b487d8d6/pydantic-2.13.4.tar.gz"
    sha256 "c40756b57adaa8b1efeeced5c196f3f3b7c435f90e84ea7f443901bec8099ef6"
  end

  resource "pydantic-core" do
    url "https://files.pythonhosted.org/packages/9d/56/921726b776ace8d8f5db44c4ef961006580d91dc52b803c489fafd1aa249/pydantic_core-2.46.4.tar.gz"
    sha256 "62f875393d7f270851f20523dd2e29f082bcc82292d66db2b64ea71f64b6e1c1"
  end

  resource "python-dotenv" do
    url "https://files.pythonhosted.org/packages/82/ed/0301aeeac3e5353ef3d94b6ec08bbcabd04a72018415dcb29e588514bba8/python_dotenv-1.2.2.tar.gz"
    sha256 "2c371a91fbd7ba082c2c1dc1f8bf89ca22564a087c2c287cd9b662adde799cf3"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  resource "qrcode" do
    url "https://files.pythonhosted.org/packages/8f/b2/7fc2931bfae0af02d5f53b174e9cf701adbb35f39d69c2af63d4a39f81a9/qrcode-8.2.tar.gz"
    sha256 "35c3f2a4172b33136ab9f6b3ef1c00260dd2f66f858f24d88418a015f446506c"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end

  resource "starlette" do
    url "https://files.pythonhosted.org/packages/0f/3c/76d2fd1f1357ed0f0108d8a5aa233dcf16e2946a8559c84912fe08e01ac7/starlette-1.4.1.tar.gz"
    sha256 "b7332de6e9375593a29ba9eee1e6ecfeb3eb2043e2e19a13b4b71da73ff35540"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  resource "typing-inspection" do
    url "https://files.pythonhosted.org/packages/55/e3/70399cb7dd41c10ac53367ae42139cf4b1ca5f36bb3dc6c9d33acdb43655/typing_inspection-0.4.2.tar.gz"
    sha256 "ba561c48a67c5958007083d386c3295464928b01faa735ab8547c5692e87f464"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/d4/a4/bbf89623456fed491a6620fb1983795ae40d3bdd29baa3816895f4047240/urllib3-2.8.1.tar.gz"
    sha256 "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
  end

  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/03/18/ccce41535dee1be77735592bd19965f3972c82e07ee703d324709496b716/uvicorn-0.52.1.tar.gz"
    sha256 "112ec661814189acbccd3f7b86460147cc065fc92c0821afa78918780e4354dd"
  end

  resource "uvloop" do
    url "https://files.pythonhosted.org/packages/4f/07/10cae3b876535a0b9d7fedbafb15a25b3c076aad6908cf06810c9447c453/uvloop-0.24.0.tar.gz"
    sha256 "5249873ab53a31c2593c5edcfe0cbb334c733b3f15740e0b8576bb3b66c7ce3b"
  end

  resource "watchfiles" do
    url "https://files.pythonhosted.org/packages/cd/41/5e1a4bb12aac5f1493fa1bdc11154eca3b258ca4eba65d39c473fe19d8e9/watchfiles-1.2.0.tar.gz"
    sha256 "c995fba777f1ea992f090f9236e9284cf7a5d1a0130dd5a3d82c598cacd76838"
  end

  resource "websockets" do
    url "https://files.pythonhosted.org/packages/f7/96/e01084f83a64bcb3a27994bd0cb0db68ff29d9c6707fae37ec19b18ba990/websockets-17.0.1.tar.gz"
    sha256 "5baa9bc0dfbae8c507e51c8cf1b6d4628086f7a87bbd3a9952bd5f035451f1cc"
  end

  def install
    virtualenv_install_with_resources
  end

  def post_install
    (var/"aither").mkpath
  end

  test do
    # `bin/aither` does NOT exist — the old test asserted a command that is not
    # one of our console scripts (adk, adk-py, awdk, adk-serve,
    # adk-workspace, adk-bug, adk-shell), so `brew test` could only ever fail.
    # Same class as the onboarding-funnel rule: never advertise a command the
    # package does not ship.
    # NOT `adk --version` -- there is no such flag and no `version`
    # subcommand (measured: both exit 2). The comment below this block warns
    # against asserting a command the package does not ship, and the previous
    # line did exactly that. `--help` proves the console script resolves, which
    # is what a formula test is for; the version is read where it actually
    # lives.
    assert_match "usage", shell_output("#{bin}/adk --help 2>&1")
    assert_match version.to_s,
                 shell_output("#{libexec}/bin/python -c 'import adk; print(adk.__version__)'")
    # The uvx/registry entrypoint must exist too — `uvx aither-adk` and the ACP
    # registry listing both invoke it by that exact name.
    assert_predicate bin/"awdk", :exist?
  end
end
