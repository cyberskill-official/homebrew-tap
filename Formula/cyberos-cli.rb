# TASK-APP-006 follow-up: Homebrew Formula for the CyberOS Layer 1 CLI.
#
# This is the npm-published payload (@cyberskill/cyberos, release.yml's "npm" job,
# trusted-publishing OIDC, no token). It is a DIFFERENT product from the CyberOS.app
# GUI shipped by the "cyberos" Cask in this same tap: this one installs a cryptographic
# memory/audit store (BRAIN store) plus gates and an MCP server into a target repo.
# They share the name "cyberos" upstream; this Formula is named cyberos-cli to keep
# `brew install cyberos-cli` unambiguous from `brew install --cask cyberos`.
#
# version + sha256 are re-derived from the actual npm tarball, not hand-typed:
# curl -sL -o t.tgz "$(npm view @cyberskill/cyberos dist.tarball)" && sha256sum t.tgz
class CyberosCli < Formula
  desc "CyberOS Layer 1 CLI: memory/audit store, gates, and MCP server for any repo"
  homepage "https://os.cyberskill.world/"
  url "https://registry.npmjs.org/@cyberskill/cyberos/-/cyberos-1.0.9.tgz"
  sha256 "33f5d741f202ba764bd537fc8fe5c497216b6cd29c15959f72db52694b4450cf"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    # Exit code on --help isn't confirmed (not yet run through `brew test` for real),
    # so this only checks the binary exists and is executable rather than asserting
    # a specific exit status or output shape.
    assert_predicate bin/"cyberos", :exist?
    assert_predicate bin/"cyberos", :executable?
  end
end
