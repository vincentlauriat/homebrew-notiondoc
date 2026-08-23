class Notiondoc < Formula
  desc "Synchronize local Markdown/Text/JSON/Excel/PDF files to Notion pages"
  homepage "https://github.com/vincentlauriat/NotionDoc"
  url "https://github.com/vincentlauriat/NotionDoc/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "3b8337c3a12afdff900de78c9e5da36bf9c13eed463195401ada71d0d4dfc161"
  license "MIT"

  depends_on "node"

  def install
    # Install all dependencies (including devDependencies for TypeScript compilation)
    system "npm", "install"

    # Compile TypeScript → JavaScript
    system "npm", "run", "build"

    # Remove devDependencies before copying to libexec
    system "npm", "prune", "--omit=dev"

    # Install the package to libexec
    libexec.install Dir["*"]

    # Create a wrapper script in bin/
    (bin/"notiondoc").write <<~SCRIPT
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/dist/index.js" "$@"
    SCRIPT
  end

  test do
    assert_match "notiondoc", shell_output("#{bin}/notiondoc --version 2>&1")
  end
end
