# Homebrew formula TEMPLATE for the Omnigent CLI (`omnigent` / `omni`).
#
# The volatile parts of this formula are regenerated on every release by
# `generate_formula.py` (run from `.github/workflows/homebrew-tap-pr.yml`) and
# spliced into this file via three placeholders that live ONLY in the class body
# below — keep them out of this comment or the splicer will mangle it:
#   * the stable `url` / `sha256` lines  -> the released omnigent sdist on PyPI
#   * the per-dependency `resource` stanzas (one per package in the closure: the
#     PyPI sdist, or a pinned wheel for WHEEL_REQUIRED / PREFER_WHEEL)
#
# Edit the hand-tuned STRUCTURAL parts here (desc, depends_on, install, test).
# Edit the dependency set in omnigent-ai/omnigent's `pyproject.toml`
# (`[project.dependencies]` and the bundled `cursor` extra).
# When you change the brewed `depends_on ... => :no_linkage` set, also update the
# `BREWED_EXCLUSIONS` in `generate_formula.py` so those packages are emitted as
# resources (or not) to match.
#
# `bottle do … end` and `revision` are deliberately NOT here: Homebrew's
# `brew pr-pull` adds the bottle block after `brew test-bot` builds it, and
# bumps `revision` on each rebuild. A new version starts at revision 0
# (omitted).
class Omnigent < Formula
  include Language::Python::Virtualenv

  desc "Meta-harness for AI agents"
  homepage "https://github.com/omnigent-ai/omnigent"
  url "https://files.pythonhosted.org/packages/1e/c7/3f0c466c49badc65a814a1e759425f91640e7f569851a94add3b81b14290/omnigent-0.27.0.tar.gz"
  sha256 "3e1550cbcc41fb76acec36846ce1cb56785f52956f29353f564f07b7f67a86d9"
  license "Apache-2.0"

  # Most compiled extensions come from upstream wheels (see PREFER_WHEEL in
  # generate_formula.py). jiter, tiktoken and watchfiles still build here, because
  # their maturin wheels have no Mach-O install-name padding and Homebrew cannot
  # relocate them -- hence the Rust toolchain and the RUSTFLAGS below.
  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  # certifi, cryptography, pydantic (which bundles pydantic-core), and rpds-py
  # are provided by Homebrew formulae rather than built as virtualenv resources.
  # The compiled ones would otherwise need a Rust/C build, and their transitive
  # deps (cffi, pycparser) come along for free. The virtualenv is created with
  # system site-packages, so it imports them from the brewed python. :no_linkage
  # because they are Python imports, not libraries this formula links against.
  depends_on "certifi" => :no_linkage
  depends_on "cryptography" => :no_linkage
  depends_on "libyaml"
  depends_on "pydantic" => :no_linkage
  depends_on "python@3.14"
  depends_on "rpds-py" => :no_linkage
  depends_on "tmux"

  resource "alembic" do
    url "https://files.pythonhosted.org/packages/93/1c/00909e0fbebad2121d916fdcab044cae988146680e9ee4387ba25fef8747/alembic-1.20.1.tar.gz"
    sha256 "83490def1f723413db5096591f7609ac52544805be93849170088ed04f5a2e0b"
  end
  resource "annotated-doc" do
    url "https://files.pythonhosted.org/packages/0b/7d/bdbf3062e5dae31da8b3de1e3269110beb93d268df4a7f6d22b167c6cee0/annotated_doc-0.0.7.tar.gz"
    sha256 "0a30ef8f5322a4173720ae6712dc9a5e58f5a19868f3f167b4b5778db066c2b5"
  end
  resource "annotated-types" do
    url "https://files.pythonhosted.org/packages/5f/56/a8120250d128bed162cd73c76d45f6ef9991f3e068f62a8ee060afa3104a/annotated_types-0.8.0.tar.gz"
    sha256 "13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7"
  end
  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a1/98/7e457a3b014976887a050561955c0b76e1e7e2d6e27b78ecef2ef80518f2/anyio-4.16.0.tar.gz"
    sha256 "59bb03251907983d1603d27c3087ddb1e93299ea2163adcdba37899a4fb12ffb"
  end
  resource "argon2-cffi" do
    url "https://files.pythonhosted.org/packages/0e/89/ce5af8a7d472a67cc819d5d998aa8c82c5d860608c4db9f46f1162d7dab9/argon2_cffi-25.1.0.tar.gz"
    sha256 "694ae5cc8a42f4c4e2bf2ca0e64e51e23a040c6a517a85074683d3959e1346c1"
  end
  resource "argon2-cffi-bindings" do
    url "https://files.pythonhosted.org/packages/76/3b/f7bd1daac24c7017b6d09d05c56bb3f71aaae76b2ac4234ed2c00e0dd2d2/argon2_cffi_bindings-26.2.0.tar.gz"
    sha256 "f21ab89bb9850f32b9ca038d9961424bb0d3669d579cbbbfed068cffa6fc0643"
  end
  resource "attrs" do
    url "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz"
    sha256 "d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32"
  end
  resource "cachetools" do
    url "https://files.pythonhosted.org/packages/de/12/a6bf1b67246d4f4b6350a357be9516b48edbd6d566387b1ae86f0a563a20/cachetools-7.3.6.tar.gz"
    sha256 "19ffdb620f3bca019c2d504537644053200307889a2da225ce7bc1ab769ab309"
  end
  resource "cel-python" do
    url "https://files.pythonhosted.org/packages/61/4e/f821948a5bbd7a98a218720f831a62216f79a98e43b13d9ab2f98e37c5f8/cel_python-0.5.0.tar.gz"
    sha256 "3eb0a619e8df0f338d0430cda01427a742e77e3c433a1c7c3ebd409cd804c45a"
  end
  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end
  resource "claude-agent-sdk" do
    url "https://files.pythonhosted.org/packages/4e/2c/1e55d0a68bf4e8310c9f9bc004bbe30fc319dd36f81903d115e6da71023c/claude_agent_sdk-0.2.195.tar.gz"
    sha256 "207869bda03e5f9b8800202c963c108ff296b9c66de4fd7a960b22e8c5451934"
  end
  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end
  resource "cursor-sdk" do
    url "https://files.pythonhosted.org/packages/73/a8/f403afc3dd2f5986de91d5e57e1378cbb2c2f80b79f74bb839a26884d14f/cursor_sdk-1.6.0.tar.gz"
    sha256 "6e140aab3e924deb736cc19a8c1d2188667d8204e23aa3b319583d98fd242ab2"
  end
  resource "distro" do
    url "https://files.pythonhosted.org/packages/fc/f8/98eea607f65de6527f8a2e8885fc8015d3e6f5775df186e443e0964a11c3/distro-1.9.0.tar.gz"
    sha256 "2fa77c6fd8940f116ee1d6b94a2f90b13b5ea8d019b98bc8bafdcabcdd9bdbed"
  end
  resource "fastapi" do
    url "https://files.pythonhosted.org/packages/de/dd/09a609d780b34e6d4350036f00422574139c3f242bba8436affae96d3f87/fastapi-0.168.1.tar.gz"
    sha256 "d1fb01eb0cd91bb28f9363dd7b5f836e51d38df9d03361fe936d968354cb3d28"
  end
  resource "filelock" do
    url "https://files.pythonhosted.org/packages/33/44/5d37914469482422d81588e1fa7b887f4ce7766bff6cae20fa3c954f306e/filelock-4.6.1.tar.gz"
    sha256 "b72b07931ad7e6033dd8c056d539727a97ada691de0b78cdc4c6cdc917fcc5c0"
  end
  resource "frizbee" do
    url "https://files.pythonhosted.org/packages/79/08/c3155a7cc678fef7c3dbf40e2a35b8caa3dc7ee5bfaf06caf0b84932402b/frizbee-0.13.0.tar.gz"
    sha256 "342327ddbfa16ebe30dbecdd65ac3b05dd961ae951fc02f0bb4ad84a941cf356"
  end
  resource "ftfy" do
    url "https://files.pythonhosted.org/packages/a5/d3/8650919bc3c7c6e90ee3fa7fd618bf373cbbe55dff043bd67353dbb20cd8/ftfy-6.3.1.tar.gz"
    sha256 "9b3c3d90f84fb267fe64d375a07b7f8912d817cf86009ae134aa03e1819506ec"
  end
  resource "google-re2" do
    on_arm do
      url "https://files.pythonhosted.org/packages/6f/aa/b7aae72c95d33478afa306b7574deac73443df803db5b01dd4e083a87923/google_re2-1.1.20261208-1-cp314-cp314-macosx_15_0_arm64.whl"
      sha256 "806c84e36c9d2e76cc9363792a13ed4e2e1d82dc5fbd12d12939d07e367bceb4"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/23/aa/9680013a6a8c7857fb2c624d968e693e5706d440b99390a6978e72f4e4c5/google_re2-1.1.20261208-1-cp314-cp314-macosx_15_0_x86_64.whl"
      sha256 "906540887af6660a488482c1d40b91c4228581a16e628c7690164c411b31b4e4"
    end
  end
  resource "griffelib" do
    url "https://files.pythonhosted.org/packages/36/e2/0f5d8ed08766bc6dcd3eebf5a6623d83cbca33a6e4c90aef57156ce745ad/griffelib-2.4.1.tar.gz"
    sha256 "40c028dd2e623f464423f0e11e3c553158f1cf4f1368239a370534d73e1407ff"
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
    on_arm do
      url "https://files.pythonhosted.org/packages/31/39/0965023968452245ece67b161adbf7c5652f8d0697ac69312f9d21849411/httptools-0.9.0-cp314-cp314-macosx_11_0_arm64.whl"
      sha256 "1a4050a651e1f2faf05eb028ce9f2168abbcee9e24b209f5c1f2eb96d8c569e4"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/31/39/a6ec662d81059e505e953af709797038e83e489014df721e506f4fd0d3c5/httptools-0.9.0-cp314-cp314-macosx_11_0_x86_64.whl"
      sha256 "130635fea6e611a6b2026120037965ddb88b3dafd11bb64e264b101a70a76630"
    end
  end
  resource "httpx" do
    url "https://files.pythonhosted.org/packages/9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c/httpx-0.29.0.tar.gz"
    sha256 "700928ee6c1f4213795e67c47eba8f8553639069fea89199f71d654e38edc593"
  end
  resource "httpx-sse" do
    url "https://files.pythonhosted.org/packages/0f/4c/751061ffa58615a32c31b2d82e8482be8dd4a89154f003147acee90f2be9/httpx_sse-0.4.3.tar.gz"
    sha256 "9b1ed0127459a66014aec3c56bebd93da3c1bc8bb6618c8082039a44889a755d"
  end
  resource "idna" do
    url "https://files.pythonhosted.org/packages/f4/93/83426e4c44739bb1a111a50d9bbb4a6153da9626b0a662a5abf646d95a02/idna-3.22.tar.gz"
    sha256 "136575f565152762663bf6bd8c7f11b78fc2e31c9b7bc2305c5a7bc61b7788ed"
  end
  resource "jaraco-classes" do
    url "https://files.pythonhosted.org/packages/06/c0/ed4a27bc5571b99e3cff68f8a9fa5b56ff7df1c2251cc715a652ddd26402/jaraco.classes-3.4.0.tar.gz"
    sha256 "47a024b51d0239c0dd8c8540c6c7f484be3b8fcf0b2d85c13825780d3b3f3acd"
  end
  resource "jaraco-context" do
    url "https://files.pythonhosted.org/packages/af/50/4763cd07e722bb6285316d390a164bc7e479db9d90daa769f22578f698b4/jaraco_context-6.1.2.tar.gz"
    sha256 "f1a6c9d391e661cc5b8d39861ff077a7dc24dc23833ccee564b234b81c82dfe3"
  end
  resource "jaraco-functools" do
    url "https://files.pythonhosted.org/packages/6c/1f/c23395957d41ccf27c4e535c3d334c4051e5395b3752057ba4cbaec35c56/jaraco_functools-4.6.0.tar.gz"
    sha256 "880c577ec9720b3a052d5bc611fb9f2269b3d87902ef42440df443b88e443280"
  end
  resource "jiter" do
    url "https://files.pythonhosted.org/packages/67/de/8dfd06a2153d8ab6a83a8ca8f8ae3ff860ce2fe324ee6a5d05294b621c2a/jiter-0.19.0.tar.gz"
    sha256 "ba3064f8be276d7cfb83c2fb85c858be533da2c2f80f9b048c3781b45a57a195"
  end
  resource "jmespath" do
    url "https://files.pythonhosted.org/packages/d3/59/322338183ecda247fb5d1763a6cbe46eff7222eaeebafd9fa65d4bf5cb11/jmespath-1.1.0.tar.gz"
    sha256 "472c87d80f36026ae83c6ddd0f1d05d4e510134ed462851fd5f754c8c3cbb88d"
  end
  resource "json5" do
    url "https://files.pythonhosted.org/packages/16/1f/58a4d7ee466f81bc3c7337036380fc6d49de3afb7855d74f8121b1e89b32/json5-0.17.3.tar.gz"
    sha256 "8d0278ad34ebaa9c3af76d9519274811830224a2d1cd5af156dbd067f461b8a4"
  end
  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/b3/fc/e067678238fa451312d4c62bf6e6cf5ec56375422aee02f9cb5f909b3047/jsonschema-4.26.0.tar.gz"
    sha256 "0c26707e2efad8aa1bfc5b7ce170f3fccc2e4918ff85989ba9ffa9facb2be326"
  end
  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/19/74/a633ee74eb36c44aa6d1095e7cc5569bebf04342ee146178e2d36600708b/jsonschema_specifications-2025.9.1.tar.gz"
    sha256 "b540987f239e745613c7a9176f3edb72b832a4ac465cf02712288397832b5e8d"
  end
  resource "keyring" do
    url "https://files.pythonhosted.org/packages/43/4b/674af6ef2f97d56f0ab5153bf0bfa28ccb6c3ed4d1babf4305449668807b/keyring-25.7.0.tar.gz"
    sha256 "fe01bd85eb3f8fb3dd0405defdeac9a5b4f6f0439edbb3149577f244a2e8245b"
  end
  resource "lark" do
    url "https://files.pythonhosted.org/packages/da/34/28fff3ab31ccff1fd4f6c7c7b0ceb2b6968d8ea4950663eadcb5720591a0/lark-1.3.1.tar.gz"
    sha256 "b426a7a6d6d53189d318f2b6236ab5d6429eaf09259f1ca33eb716eed10d2905"
  end
  resource "mako" do
    url "https://files.pythonhosted.org/packages/5a/09/e07c4b5579a79f4b16f8d4f29f6c54514ac787c4ad506b8c4f28a0e6b0bf/mako-1.4.3.tar.gz"
    sha256 "cd6537fe88d5fec315c55c2f8529bc4ce7a9a352ad7db3eeaa6a66e2dd4ec37a"
  end
  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/16/fc/cee2c45553c9a9bf77d8b0c391560c556d7ed756b1f0bb35eb5d48db09ea/markdown_it_py-4.3.0.tar.gz"
    sha256 "91a58fa5b72c71a40cf7177250fd767480d7a2bb3ac426ccfb76fb90305fdaaa"
  end
  resource "markupsafe" do
    on_arm do
      url "https://files.pythonhosted.org/packages/ad/40/e2d117b048d47282ade906fbfd92814cbee5647afc13fda88a3406039372/markupsafe-3.0.4-cp314-cp314-macosx_11_0_arm64.whl"
      sha256 "52704c5d36eb6dda8866493decd61111fff86244c9b1ad225ca01b9e91e5970f"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/6c/ab/2f8488f0f817a39fca068d2b17daf446bf5cdb3eae28c3720af534d873b4/markupsafe-3.0.4-cp314-cp314-macosx_10_15_x86_64.whl"
      sha256 "4cf3468d5ec187ffffcaca8e61929a37448f215dafc1386a12c750a72fe53634"
    end
  end
  resource "mcp" do
    url "https://files.pythonhosted.org/packages/ba/93/0142dc84a666daf8ad51a34268f34c12fd6fda4f3810c4be2504eecc8212/mcp-1.30.0.tar.gz"
    sha256 "445414625fce5c295faa505bb11bacece661ab6f4028d57c935db57820b7a3e4"
  end
  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end
  resource "more-itertools" do
    url "https://files.pythonhosted.org/packages/52/b8/c63995bebbb9ac9c059350e0fb8c82c2420c85aeca7d34e40aecf3df9281/more_itertools-11.2.1.tar.gz"
    sha256 "cbf08fd0af284dc69718b9b76a8e6203df624d70209ea511e4219d350c856f63"
  end
  resource "omnigent-client" do
    url "https://files.pythonhosted.org/packages/e1/72/b14c05425dea6609e770d438dd96292c1761fb954b582e919c815647d315/omnigent_client-0.27.0.tar.gz"
    sha256 "5e18c5160f49344302b2f3877fde73825592777e136f2aa15b12f3c2c74e5880"
  end
  resource "omnigent-ui-sdk" do
    url "https://files.pythonhosted.org/packages/dc/3e/ac9501745017f7b3699da3bd4f0b6cba69b6b1647e8b7291452638bab49d/omnigent_ui_sdk-0.27.0.tar.gz"
    sha256 "ef2a71697c97f700e666d9c63abbf4b1b1f35ad0d9ea564b880877cf9b2ed3be"
  end
  resource "openai" do
    url "https://files.pythonhosted.org/packages/49/f5/7c7cb955305cb41f7f3c5fd7e0e38bf6bbf2658468863d4b7b868a5cb8df/openai-2.44.0.tar.gz"
    sha256 "68a5a5ffad82b8ff7d451c437529fb64f7c3b8123aaf0c021966a882d9e3947d"
  end
  resource "openai-agents" do
    url "https://files.pythonhosted.org/packages/4f/e8/a3bc1a91af9c71d2934f8e2f3eee2954540fa95d47b0e3f155d348d91b38/openai_agents-0.13.6.tar.gz"
    sha256 "de7b3add7933ae704a5ee6e531f650d8aabb3ebaa1631f458ba39684a5ed966e"
  end
  resource "opentelemetry-api" do
    url "https://files.pythonhosted.org/packages/7d/b0/99de1d44362c8cafb4ea383f28274fd5af2c06ca538983c912e1f9a6ec67/opentelemetry_api-1.46.1.tar.gz"
    sha256 "070965952c8c5c5fe4784b19c1a413aaa9d4f9e0651bc3cbac4aa8a74888acd9"
  end
  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a"
  end
  resource "pendulum" do
    url "https://files.pythonhosted.org/packages/af/d8/2733a7d2533a61bd3f94a996f5ce2a0784d6ed3636dc2d4adb0c1f9fbb0f/pendulum-3.3.0-py3-none-any.whl"
    sha256 "3a89816a1aaa6f068fe17f30ddd6c5d9a4a8dad62f8612da28c29a8810773fd4"
  end
  resource "pexpect" do
    url "https://files.pythonhosted.org/packages/42/92/cc564bf6381ff43ce1f4d06852fc19a2f11d180f23dc32d9588bee2f149d/pexpect-4.9.0.tar.gz"
    sha256 "ee7d41123f3c9911050ea2c2dac107568dc43b2d3b0c7557a33212c398ead30f"
  end
  resource "pillow" do
    on_arm do
      url "https://files.pythonhosted.org/packages/b5/f4/0bf6f1ac9ba7ee2ffe9914aeb410a1035a0c1a3c42f122388d7fc950bc4b/pillow-13.0.0-cp314-cp314-macosx_11_0_arm64.whl"
      sha256 "d9b0a2bee3f3e03e9f29057aedb807dbf1e1d96ee1b9d0f422d9db6c8583271d"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/84/a1/be060135d85187b25fa8b2573786c0e45c62ae27527fff5257675eb97f4a/pillow-13.0.0-cp314-cp314-macosx_10_15_x86_64.whl"
      sha256 "49c12af515073e9bf511e4ef736743bf70d531a643668722279314b937742ba4"
    end
  end
  resource "prompt-toolkit" do
    url "https://files.pythonhosted.org/packages/7d/ea/39b988c938f75cb75d7045b5c69f8bfed47ee2152c8837fb403de29d6fb8/prompt_toolkit-3.0.53.tar.gz"
    sha256 "9ec8a0ad96d5c56148b3f914aa79c1564c3fde5d2e6b876e7bc327e353cf8fa6"
  end
  resource "protobuf" do
    url "https://files.pythonhosted.org/packages/53/e5/f82eb3a0ea14f7894eaa586320f3b62765365c2b49de1669836f2bc1f697/protobuf-7.37.0-cp310-abi3-macosx_10_9_universal2.whl"
    sha256 "707d3e47a92fa0756dba406fef964afd19b43983dbeb95fda408c9915b78cd18"
  end
  resource "psutil" do
    url "https://files.pythonhosted.org/packages/aa/c6/d1ddf4abb55e93cebc4f2ed8b5d6dbad109ecb8d63748dd2b20ab5e57ebe/psutil-7.2.2.tar.gz"
    sha256 "0746f5f8d406af344fd547f1c8daa5f5c33dbc293bb8d6a16d80b4bb88f59372"
  end
  resource "ptyprocess" do
    url "https://files.pythonhosted.org/packages/20/e5/16ff212c1e452235a90aeb09066144d0c5a6a8c0834397e03f5224495c4e/ptyprocess-0.7.0.tar.gz"
    sha256 "5c5d0a3b48ceee0b48485e0c26037c0acd7d29765ca3fbb5cb3831d347423220"
  end
  resource "pydantic-settings" do
    url "https://files.pythonhosted.org/packages/5b/4f/bc9ffaa137ad0f0b0391632531e089cb0a6cfc879d7ef3185cfc00af60ab/pydantic_settings-2.16.4.tar.gz"
    sha256 "673acf91cd87e608bdebb9fe45796ba643714357299f9484642d5601b145b508"
  end
  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end
  resource "pyjwt" do
    url "https://files.pythonhosted.org/packages/43/ea/5194e52748b0da83d71e082d75496eaec6e58f419f5e184786ded517e6a9/pyjwt-2.15.1.tar.gz"
    sha256 "4f259e80cdfb6b3fc18a7de51fd1ef9ec79652f25019bae68975ca2468a34df8"
  end
  resource "pyte" do
    url "https://files.pythonhosted.org/packages/ab/ab/b599762933eba04de7dc5b31ae083112a6c9a9db15b01d3109ad797559d9/pyte-0.8.2.tar.gz"
    sha256 "5af970e843fa96a97149d64e170c984721f20e52227a2f57f0a54207f08f083f"
  end
  resource "python-dateutil" do
    url "https://files.pythonhosted.org/packages/66/c0/0c8b6ad9f17a802ee498c46e004a0eb49bc148f2fd230864601a86dcf6db/python-dateutil-2.9.0.post0.tar.gz"
    sha256 "37dd54208da7e1cd875388217d5e00ebd4179249f90fb72437e91a35459a0ad3"
  end
  resource "python-dotenv" do
    url "https://files.pythonhosted.org/packages/74/26/2fbeedb218a787a5eea551c7532cac4e009f83d689dd2faa0d0353473f86/python_dotenv-1.2.4.tar.gz"
    sha256 "f0d53e69935a851c0dcc78f3ab7aaccd8cabef0b92382b576b824212902873c0"
  end
  resource "python-multipart" do
    url "https://files.pythonhosted.org/packages/7e/c0/c753d487a83d873f6946cee6cbc26cea3fe59a476ad0de99a14938a2fbd8/python_multipart-0.0.34.tar.gz"
    sha256 "b998ae90ca6e1e363261ce2e0e230281b8af53867b757970abd69ee9edcd843a"
  end
  resource "pyyaml" do
    on_arm do
      url "https://files.pythonhosted.org/packages/66/ec/304dd51200232a60c94fcc654368a8fa3af2b28f026f340d0121e2b801cb/pyyaml-6.0.5-cp314-cp314-macosx_11_0_arm64.whl"
      sha256 "cc7d000b00dad317f2a7498e5a1dad502aab02e1e174e6bd209e9c7b4eaece4b"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/d9/ca/7b55fe3f6a599ad4cb76fab1c2222064cb5a8147de821551a46301a81043/pyyaml-6.0.5-cp314-cp314-macosx_10_15_x86_64.whl"
      sha256 "3db641018e7a2de2f5c43c4130a9f6858ab7f1091c31bc9dab9fe8e5620ae39b"
    end
  end
  resource "referencing" do
    url "https://files.pythonhosted.org/packages/22/f5/df4e9027acead3ecc63e50fe1e36aca1523e1719559c499951bb4b53188f/referencing-0.37.0.tar.gz"
    sha256 "44aefc3142c5b842538163acb373e24cce6632bd54bdb01b21ad5863489f50d8"
  end
  resource "regex" do
    url "https://files.pythonhosted.org/packages/7b/0a/d81abc4ad5d79ddeeec8ff2b2b80ba5e36261c06d2323f2fafad06d76ff8/regex-2026.12.10-cp314-cp314-macosx_10_15_universal2.whl"
    sha256 "7f075a44481d540a4a91616dcacae82ae8d1c73b5e710f09ea5f3c1a5249f947"
  end
  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end
  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end
  resource "six" do
    url "https://files.pythonhosted.org/packages/94/e7/b2c673351809dca68a0e064b6af791aa332cf192da575fd474ed7d6f16a2/six-1.17.0.tar.gz"
    sha256 "ff70335d468e7eb6ec65b95b99d3a2836546063f63acc5171de367e834932a81"
  end
  resource "sniffio" do
    url "https://files.pythonhosted.org/packages/a2/87/a6771e1546d97e7e041b6ae58d80074f81b7d5121207425c964ddf5cfdbd/sniffio-1.3.1.tar.gz"
    sha256 "f4324edc670a0f49750a81b895f35c3adb843cca46f0530f79fc1babb23789dc"
  end
  resource "sqlalchemy" do
    url "https://files.pythonhosted.org/packages/a2/bb/5779a9a9a8557567a51728bcc402c14adbc5fff9d5fdfef4e47224a1d214/sqlalchemy-2.1.10.tar.gz"
    sha256 "fea5643722303be9cd9a9bb18924fb451046522d3a83d9b1dea118411575b182"
  end
  resource "sse-starlette" do
    url "https://files.pythonhosted.org/packages/e5/74/65d52700401033bd2a0f230f92d909c66e08057a8adbe910acf5ad77bce0/sse_starlette-4.0.1.tar.gz"
    sha256 "9c17694696fc98f91a5bf2b358c9e2d6c9269e44ad452f4f8feb5c124dcc9e38"
  end
  resource "starlette" do
    url "https://files.pythonhosted.org/packages/48/bb/3d8757f21e9a53d9035c9eb039a777047139a16bfdbedfc7a58241c3d914/starlette-1.10.0.tar.gz"
    sha256 "b8399098d4c1e3522734f7235dc79b1fc967f96cf139c81e0fa30479e0685f9b"
  end
  resource "tiktoken" do
    url "https://files.pythonhosted.org/packages/66/62/167a842aa0429d45f5e797354fd4343a96f6043d67d0513c675c7b8d36e6/tiktoken-0.14.0.tar.gz"
    sha256 "231dec90efcdccf1b565a1416107736f1e09b1a08fe736ef9d6363e626d03874"
  end
  resource "tomlkit" do
    url "https://files.pythonhosted.org/packages/c9/85/4a7c68111c057a6498f5bc721ef93b388b420bb31d7020759f18a5f0c2ec/tomlkit-0.15.3.tar.gz"
    sha256 "b3c3020ec1a4bd469d12e31fb4da938e7f6ba758cdbec3fd9047db63120eaf81"
  end
  resource "tqdm" do
    url "https://files.pythonhosted.org/packages/68/5d/76f17d96e65e5f163a14e16be5e52e6b86aab549c9fd36a016e731256081/tqdm-4.70.2.tar.gz"
    sha256 "ade66c02b42aad5b97ae4ac56d6a3811e1bba404be081ae325e95d510f39079c"
  end
  resource "types-requests" do
    url "https://files.pythonhosted.org/packages/a6/15/63ec82f647272ae3df5124def156344ab8856d29d8c4931947f1f15c003b/types_requests-2.33.0.20261030.tar.gz"
    sha256 "42d75eb02ed0f8220904c8fc08d3129742e7fce42fd5cf706395c8bb4c0ad990"
  end
  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end
  resource "typing-inspection" do
    url "https://files.pythonhosted.org/packages/ff/50/0195198eb1d75bab716bb0a813abea4cc394bfa17a92a189f021a34859af/typing_inspection-0.4.5.tar.gz"
    sha256 "7f16c411e7930dc79596d42ab44672a3fe5f60eb34b781a1647e7872363120c7"
  end
  resource "tzdata" do
    url "https://files.pythonhosted.org/packages/7a/29/6a1391d31cd00ff9e927215a224a880e1e84e826b64ba80a499e51c074d8/tzdata-2026.6.tar.gz"
    sha256 "85d2cd9c09f81f0bb29db27759fc83af4f1e620efb814f8c5bf8b4cc4feece6d"
  end
  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/d4/a4/bbf89623456fed491a6620fb1983795ae40d3bdd29baa3816895f4047240/urllib3-2.8.1.tar.gz"
    sha256 "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
  end
  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/5d/3c/8c3871968aa2fd6ecbc8c446ac285bff7f370ffa2c7d0d83c92ef822e6d7/uvicorn-0.57.0.tar.gz"
    sha256 "f5e31b22f98a13f276241bfc971f639e6fc97b7e34019d9056f99e9eeac3f276"
  end
  resource "uvloop" do
    url "https://files.pythonhosted.org/packages/5e/e7/e8595ddc8f1948f165ed13e84707a2eefd3e5bd5eb1ca882d89a2faf0de5/uvloop-0.24.0-cp314-cp314-macosx_10_15_universal2.whl"
    sha256 "58531543394a336e0beff8aa9917b6b78050ffcac3b38a22226c30fd59333186"
  end
  resource "watchfiles" do
    url "https://files.pythonhosted.org/packages/b3/68/e6aa0b77d217b31f8f486ec0cdfe5e00e6e38dc0be657e7d85819b9faf0a/watchfiles-1.3.0.tar.gz"
    sha256 "99aee4a07847c06820765fd7b1b49ceac4f3f711ccb7d104655a33231de1c207"
  end
  resource "wcwidth" do
    url "https://files.pythonhosted.org/packages/26/a7/47de4acf6d05145685a9c8ac9de666af935a1cf491197e8add76d4c4f21d/wcwidth-0.9.6.tar.gz"
    sha256 "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
  end
  resource "websockets" do
    url "https://files.pythonhosted.org/packages/94/54/8359678c726243d19fae38ca14a334e740782336c9f19700858c4eb64a1e/websockets-14.2.tar.gz"
    sha256 "5059ed9c54945efb321f097084b4c7e52c246f2c869815876a69d1efc4ad6eb5"
  end
  resource "zstandard" do
    on_arm do
      url "https://files.pythonhosted.org/packages/3f/af/c1012ec0096425117e0322957e9af52bc5e6e68b448ce53eb1c4935a1ee4/zstandard-0.26.0-cp314-cp314-macosx_11_0_arm64.whl"
      sha256 "8642dcadabef4e2fc110a0f5cebf83a354db74522e890d81892fddfe9cdf6dda"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/57/c9/f9209daab4f9a2bc5f18ad123f8f3ca360638a7212d64689985cacf82b4a/zstandard-0.26.0-cp314-cp314-macosx_10_15_x86_64.whl"
      sha256 "a4539443fb225204d6ea04179646e19c0b3760ee890804906e1af57515e335e9"
    end
  end

  def install
    if Homebrew::EnvConfig.non_default_variable?(:HOMEBREW_PIP_INDEX_URL) &&
       (pip_index_url = Homebrew::EnvConfig.pip_index_url.presence)
      ENV["PIP_INDEX_URL"] = pip_index_url
    end

    venv = virtualenv_create(libexec, "python3.14")

    # jiter, tiktoken and watchfiles are the only Rust builds left. Their
    # extensions must leave Mach-O header padding so Homebrew can rewrite install
    # names to the Cellar path during relocation (macOS only; the flag breaks
    # Linux ld). Everything else compiled is a prebuilt wheel.
    ENV.append_to_rustflags "-C link-args=-Wl,-headerpad_max_install_names" if OS.mac?

    if (cargo_index = ENV.fetch("HOMEBREW_CARGO_INDEX_URL", nil).presence)
      (buildpath/".cargo").mkpath
      (buildpath/".cargo/config.toml").write <<~TOML
        [source.crates-io]
        replace-with = "mirror"

        [source.mirror]
        registry = "sparse+#{cargo_index}"
      TOML
      ENV["CARGO_HOME"] = buildpath/".cargo"
    end

    # Pure-Python resources are sdists Homebrew builds in place. Every other
    # compiled extension is pinned to an upstream wheel (WHEEL_REQUIRED /
    # PREFER_WHEEL in generate_formula.py), which is what keeps this formula out of
    # cc/rustc on a 3-core bottle builder. Homebrew only auto-installs
    # `py3-none-any` wheels, so copy each platform wheel's cached download back to
    # its real filename and pip-install the file directly.
    wheels, sdists = resources.partition { |r| r.url.end_with?(".whl") }
    venv.pip_install sdists
    wheels.each do |r|
      whl = buildpath/r.url.split("/").last
      cp r.cached_download, whl
      venv.pip_install whl
    end

    venv.pip_install_and_link buildpath

    bin.install_symlink libexec/"bin/omnigent", libexec/"bin/omni"

    %w[omnigent omni].each do |cmd|
      generate_completions_from_executable(libexec/"bin/#{cmd}",
                                           base_name: cmd, shell_parameter_format: :click)
    end
  end

  test do
    system bin/"omnigent", "--help"

    # certifi, cryptography, pydantic (with pydantic-core), and rpds-py are
    # provided by Homebrew formulae and imported from the brewed python through
    # the virtualenv's system site-packages; confirm they resolve in the venv.
    system libexec/"bin/python", "-c", "import certifi, cryptography, pydantic, rpds"

    # celpy imports re2 at module scope and omnigent imports celpy behind a
    # try/except, so a google-re2 that failed to build disables inline policies
    # silently instead of failing. Import both so the gap is caught at build time.
    system libexec/"bin/python", "-c", "import re2, celpy"
  end
end
