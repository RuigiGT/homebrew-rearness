class Rearness < Formula
  include Language::Python::Virtualenv

  desc "Local-first Python Textual TUI AI harness with privacy vault and MCP support"
  homepage "https://github.com/RuigiGT/rearness"
  url "https://github.com/RuigiGT/rearness/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "39ea6da2c07278aacdbc5a1132ab82e8e05dd52ad1e60dcfed2ba445064625d7"

  depends_on :macos
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
    man1.install "man/rearness.1"
  end

  def caveats
    <<~EOS
      Ejecuta la configuración inicial con:
        rearness --config
      Inicia la interfaz TUI con:
        rearness
      Consulta el manual en terminal con:
        man rearness
      Para modelos locales instala Ollama y descarga modelos ligeros.
    EOS
  end

  test do
    assert_match "config", shell_output("#{bin}/rearness --help")
  end
end
