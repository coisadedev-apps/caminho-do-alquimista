# Como contribuir

Que bom que você quer ajudar! Dá para contribuir traduzindo, atualizando exemplos para o Elixir atual, revisando ou corrigindo erros.

## Licença das contribuições

Ao enviar um pull request, você concorda que a sua contribuição será publicada sob **[CC BY-SA 4.0](LICENSE)**, a mesma licença do livro. Isso inclui o uso comercial (a versão em PDF/EPUB vendida na Coisa de Dev Academy) e o uso por qualquer outra pessoa, nos termos da licença. O seu nome fica registrado no histórico do Git.

## Fluxo

1. **Abra (ou pegue) uma issue antes de começar.** Comente "vou fazer o capítulo X" para ninguém traduzir o mesmo capítulo em paralelo.
2. **Um capítulo por pull request.** PR pequeno é revisado rápido.
3. Rode o site localmente (`bundle exec jekyll serve`, veja o README) e confira que o capítulo renderiza direito.
4. Atualize a tabela de **Andamento** no README no mesmo PR.

## Primeira vez? Do fork ao pull request

Quem não é membro da organização não pode dar push direto neste repositório: as contribuições chegam por um **fork** (a sua cópia do projeto no GitHub). O fork é feito **uma vez só**.

1. Clique em **Fork** no topo desta página. Isso cria `github.com/<seu-usuario>/caminho-do-alquimista`.
2. Clone o **seu fork** e aponte o projeto original como `upstream`:
   ```sh
   git clone git@github.com:<seu-usuario>/caminho-do-alquimista.git
   cd caminho-do-alquimista
   git remote add upstream https://github.com/coisadedev-apps/caminho-do-alquimista.git
   ```
3. Crie uma branch para o capítulo, traduza, faça commit e dê push **no seu fork**:
   ```sh
   git switch -c traducao-cap-3
   # ... edite _includes/ch/3.md ...
   git add -A
   git commit -m "Traduz o capítulo 3: Listas"
   git push -u origin traducao-cap-3
   ```
4. O GitHub mostra um botão **Compare & pull request**. Abra o PR para a `main` do projeto, com `Closes #<número da issue>` na descrição.
5. **Pediram ajustes na revisão?** Edite, faça commit e `git push` na mesma branch. O PR atualiza sozinho: não precisa abrir outro nem refazer o fork.
6. **Antes de começar o próximo capítulo**, traga as novidades do projeto:
   ```sh
   git switch main
   git pull upstream main
   git push origin main
   git switch -c traducao-cap-4
   ```

Deixe marcada a opção **Allow edits by maintainers** ao abrir o PR: assim a gente consegue fazer pequenos ajustes direto na sua branch, se você quiser.

## Tradução

- **Português do Brasil, tom de conversa.** O original é leve e bem-humorado; mantenha isso. Adapte piadas e referências que não funcionam em português em vez de traduzir ao pé da letra.
- **Use "você".**
- **Código Elixir não se traduz:** nomes de módulos e funções (`Enum.map`, `String.upcase`), palavras reservadas e mensagens de erro que o Elixir imprime ficam como estão.
- **Pode traduzir:** nomes de variáveis, strings e comentários dos exemplos, desde que a saída mostrada no `iex` continue batendo com o código.
- **Termos técnicos:** na primeira vez, termo em português com o original entre parênteses, por exemplo "casamento de padrões (*pattern matching*)". Depois, use o mais comum na comunidade brasileira. Na dúvida, abra uma issue.
- **Edite o arquivo certo:** o texto de cada capítulo fica em `_includes/ch/<capítulo>.md` (ex.: `_includes/ch/1.md`). A pasta do capítulo (ex.: `1-appeasing-the-masses/index.md`) só inclui esse arquivo: mexa nela apenas para trocar o `title` da página.
- Não mude a estrutura HTML (`<section>`, `<aside>`, `<pre><code>`, `<span class='console-…'>`); só o texto.
- Mantenha as variáveis do Jekyll como estão (`{{site.elixir_version}}`, `{{site.erlang_version}}`). Links internos e imagens começam com `{{ site.baseurl }}/` (ex.: `{{ site.baseurl }}/a-setup-and-install`).
- Dentro dos blocos de código, use aspas retas (`"`), nunca as curvas (`“ ”`) que alguns editores colocam sozinhos.

## Atualização técnica

O original foi escrito para Elixir 1.10 / OTP 23.

- Rode **cada exemplo** num `iex` atual e copie a saída real.
- Ao trocar a versão do Elixir/OTP mostrada no livro, altere `elixir_version` e `erlang_version` no `_config.yml`, não no texto.
- Funções descontinuadas, avisos novos ou comportamento diferente: corrija o texto e explique a mudança na descrição do PR.
- Conteúdo novo (por exemplo, recursos que surgiram depois do 1.10) é bem-vindo, mas abra uma issue antes para combinar onde ele entra.

## Revisão

Todo PR passa pela revisão de um mantenedor. Para revisar o PR de outra pessoa, leia o capítulo renderizado, não só o diff.
