# Elixir: O Caminho do Alquimista

> **🇺🇸 Elixir: The Alchemist's Path** is an updated, Brazilian Portuguese adaptation of [Joy of Elixir](https://joyofelixir.com) by Ryan Bigg: a gentle introduction to programming for absolute beginners, using Elixir. The book is written in **Portuguese (pt-BR)** and kept up to date with current Elixir releases. Read it online at [coisadedev-apps.github.io/caminho-do-alquimista](https://coisadedev-apps.github.io/caminho-do-alquimista/). Licensed under [CC BY-SA 4.0](LICENSE), like the original. Not endorsed by Ryan Bigg.

Uma introdução gentil à programação com Elixir, em português, para quem nunca programou.

Leia online de graça em [coisadedev-apps.github.io/caminho-do-alquimista](https://coisadedev-apps.github.io/caminho-do-alquimista/) ou compre o PDF/EPUB na [Coisa de Dev Academy](https://coisadedevacademy.com.br). O conteúdo é o mesmo nos dois.

## De onde vem este livro

Este livro é uma adaptação de [**Joy of Elixir**](https://joyofelixir.com), de **Ryan Bigg** ([radar/joyofelixir](https://github.com/radar/joyofelixir)), publicado sob [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.pt_BR). O original está parado desde 2022 e ainda fala de Elixir 1.10. Aqui ele está sendo **traduzido, atualizado para o Elixir atual e completado**.

O histórico de commits do original foi preservado neste repositório. Esta obra não é endossada por Ryan Bigg.

## Licença

Texto e exemplos de código: **[CC BY-SA 4.0](LICENSE)**, a mesma licença do original (é uma exigência dela). Você pode copiar, compartilhar e adaptar, inclusive comercialmente, desde que dê o crédito e mantenha a mesma licença.

Crédito sugerido para quem reutilizar:

> *Elixir: O Caminho do Alquimista*, comunidade Coisa de Dev, baseado em *Joy of Elixir* de Ryan Bigg. CC BY-SA 4.0.

## Andamento

| Capítulo | Arquivo | Tradução | Atualização (Elixir atual) |
|---|---|---|---|
| Sobre | `_includes/ch/about.md` | ⬜ | ⬜ |
| I. Para quem é este livro, afinal? | `_includes/ch/i.md` | ✅ | ✅ |
| II. Elixir? Um drink, um remédio...? | `_includes/ch/ii.md` | ✅ | ✅ |
| 1. Agradando o público com código | `_includes/ch/1.md` | ✅ | ⬜ |
| 2. Onde foi que eu guardei esse valor? | `_includes/ch/2.md` | ⬜ | ⬜ |
| 3. Listas | `_includes/ch/3.md` | ⬜ | ⬜ |
| 4. Mapas | `_includes/ch/4.md` | ⬜ | ⬜ |
| 5. Funções | `_includes/ch/5.md` | ⬜ | ⬜ |
| 6. Pattern matching | `_includes/ch/6.md` | ⬜ | ⬜ |
| 7. Recapitulando a parte 2 | `_includes/ch/7.md` | ⬜ | ⬜ |
| 8. Strings, entrada e saída | `_includes/ch/8.md` | ⬜ | ⬜ |
| 9. Trabalhando com listas | `_includes/ch/9.md` | ⬜ | ⬜ |
| 10. Trabalhando com mapas | `_includes/ch/10.md` | ⬜ | ⬜ |
| 11. Trabalhando com arquivos | `_includes/ch/11.md` | ⬜ | ⬜ |
| 12. Código condicional | `_includes/ch/12.md` | ⬜ | ⬜ |
| 13. Encontrando mais funções | `_includes/ch/13.md` | ⬜ | ⬜ |
| 14. Módulos e structs | `_includes/ch/14.md` | ⬜ | ⬜ |
| 15. Recapitulando a parte 3 | `_includes/ch/15.md` | ⬜ | ⬜ |
| 16. Introdução ao Mix | `_includes/ch/16.md` | ⬜ | ⬜ |
| 17. Dependências no Mix | `_includes/ch/17.md` | ⬜ | ⬜ |
| 18. Testes automatizados | `_includes/ch/18.md` | ⬜ | ⬜ |
| A. Instalação | `_includes/ch/a.md` | ⬜ | ⬜ |
| B. Glossário | `_includes/ch/b.md` | ⬜ | ⬜ |
| Soluções dos exercícios | `_includes/ch/solutions.md` | ⬜ | ⬜ |

Os capítulos 16 a 18 ficaram incompletos no original e ainda não entram no livro completo (`book/index.md`).

## Rodando localmente

Requer Ruby com os headers de desenvolvimento e um compilador C (algumas gems compilam extensões nativas):

- Fedora: `sudo dnf install ruby-devel gcc gcc-c++ make redhat-rpm-config`
- Debian/Ubuntu: `sudo apt install ruby-dev build-essential`

```sh
bundle config set --local path vendor/bundle
bundle config set --local without test   # pula as gems dos testes de navegador
bundle install
bundle exec jekyll serve
```

Abra http://localhost:4000/caminho-do-alquimista/.

Cada capítulo é um arquivo Markdown em `_includes/ch/`. Os blocos de código ficam em HTML (`<pre><code>…</code></pre>`) para manter as cores do terminal (`console-green` etc.). Edite o texto dentro deles normalmente.

### Gerando PDF e EPUB

Com o `jekyll serve` rodando em outro terminal:

```sh
ruby pdf.rb                      # gera livro.pdf e livro.epub
CHROME=chromium-browser ruby pdf.rb   # se o seu Chrome tiver outro nome
```

Requer Chrome/Chromium e [pandoc](https://pandoc.org).

## Quer ajudar?

Leia o [CONTRIBUTING.md](CONTRIBUTING.md).
