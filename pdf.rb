#!/usr/bin/env ruby
# Gera livro.pdf e livro.epub a partir da página /book.
# Antes: `bundle exec jekyll serve` rodando em outro terminal (o PDF é impresso de localhost:4000/caminho-do-alquimista/book).
# Requer Chrome/Chromium e pandoc. Troque o navegador com CHROME=chromium-browser ruby pdf.rb

chrome = ENV.fetch("CHROME", "google-chrome")
system(chrome, "--headless", "--disable-gpu", "--no-pdf-header-footer",
       "--print-to-pdf=livro.pdf", "http://localhost:4000/caminho-do-alquimista/book/") or abort("falhou ao gerar o PDF")

# imagens com caminho relativo para o pandoc achá-las em _site
html = File.read("_site/book/index.html").gsub(%r{src="/caminho-do-alquimista/}, 'src="')
IO.popen(["pandoc", "-f", "html", "--resource-path=_site",
       "--metadata", "title=Elixir: O Caminho do Alquimista",
       "--metadata", "lang=pt-BR",
       "-o", "livro.epub"], "w") { |io| io.write(html) }
$?.success? or abort("falhou ao gerar o EPUB")
