---
layout: chapter
title: Appeasing the masses
previous_page: /ii-isnt-that-something-you-drink
next_page: /2-where-did-i-put-that-value
---

{% include ch/1.md %}

## 1. Agradando o público com código. 
O público ficou atento durante todo os capítulo(acho), absorvendo tudo que já falamos.
Mas eles estão um pouco ansiosos porque temos falado sobre linguagens de programação sem, na verdade, programarmos nada. Bem, isso é totalmente compreensível! Eu ficaria igualmente irritado se não fosse eu quem estivesse escrevendo o livro. Eu sei o que está por vir, mas eles não.
Ok, vamos acalmar a galera. Aqui vai um trecho de código:

<pre><code class='large'><span class='console-green'>"Hello, World!"</span></code></pre>

O público fica em silêncio. Seus olhares se tornam mais severos. Seu porta-voz que eles escolheram enquanto eu pensava nesse trecho — diz (ao quebrar sistematicamente a quarta parede): “Isso não passa de um monte de palavras entre aspas! Assim como essas que estou falando agora.”

O público concorda.

Ok, vocês estão certos. São mesmo algumas palavras citadas, mas são palavras citadas que tanto humanos quanto computadores conseguem entender. Isso é bem legal. Bem, pelo menos foi o que eu achei.

A multidão de humanos reunida diante de nós conhece as palavras e sabe que elas têm um significado por trás e formam uma frase compreensível. O computador conhece apenas as letras ou símbolos individuais nas palavras e não se importa se elas têm um significado ou se formam uma frase compreensível. “Essas coisas só são importantes para os humanos”, ele pensa, sem reconhecer o espírito da época do [Machine Learning](http://whatis.techtarget.com/definition/machine-learning) que surgiu recentemente.

Quando dizemos a frase para a multidão, ela consegue repeti-la facilmente para nós. Para falar com o computador, precisamos abrir um prompt para a linguagem específica que queremos usar na conversa. Linguagens diferentes têm prompts diferentes. Não podemos simplesmente falar com o computador para programá-lo. Pelo menos não ainda.

<aside>

<header markdown="span">Instalando o Elixir</header>

Talvez você ainda não tenha instalado o Elixir, e estamos prestes a precisar dele. Se você não o tiver instalado, praticamente tudo a partir deste ponto não funcionará.

Uma boa maneira de verificar se o Elixir está instalado é executar este comando no seu terminal:
<pre><code>elixir -v</code></pre>
Se este comando exibir algo parecido com isto:

<pre><code class='hljs text'>{{site.erlang_version}}

Elixir {{site.elixir_version}}</code></pre>
Isso significa que o Elixir está instalado e você pode prosseguir. Se aparecer algo como “comando não encontrado”, vá até o [Apêndice A](_includes/ch/a.md): Configuração e Instalação e siga primeiro as etapas descritas lá.
</aside>


Nesse caso, queremos falar sobre Elixir e, para isso, podemos abrir um prompt com o comando iex. iex significa “Interactive EliXir”. Para abrir um prompt, precisamos primeiro abrir nosso terminal ou o aplicativo de linha de comando. Assim que estiver aberto, podemos digitar iex nessa janela e pressionar Enter para iniciar nosso prompt iex.

<div class="grouped">

Ao iniciar, o prompt exibe:
<pre><code class="hljs text">{{site.erlang_version_truncated}}

Interactive Elixir ({{site.elixir_version}}) - ⏎
  press Ctrl+C to exit (type h() ENTER for help)</code>
</pre>

</div>

<aside>

<header markdown="span">Aquele pequeno caractere ⏎</header>
>Você não verá o `⏎` no prompt do `iex`, mas o vê aqui. Então, o que está acontecendo?
>
>Eu o coloquei lá para indicar que a linha está dividida em duas linhas neste livro. Isso foi feito para que a linha inteira coubesse no livro. Se eu não tivesse feito isso, o final da saída ficaria oculto pela margem da página. Isso não seria legal para ninguém! Você deve estar vendo isso como uma linha contínua no seu prompt do `iex`.
>
>Então, quando vir o `⏎`, basta pensar: “na verdade, isso é tudo uma única linha, mas está dividida em duas no livro”.

</aside>
Podemos ignorar tranquilamente o que foi exibido no prompt até agora. São apenas algumas informações técnicas. A última linha mostrada aqui nos diz que estamos executando o Interactive Elixir “{{site.elixir_version}}”. Isso indica que estamos usando essa versão {{site.elixir_version}} do Elixir. Também nos informa que podemos pressionar <kbd>Ctrl+C</kbd> para sair — isso encerrará o prompt do `iex` e nos levará de volta ao prompt do nosso terminal.

A próxima mensagem exibida pelo computador é:

<pre><code>iex(1)></code></pre>
Isso nos indica que o computador espera nossas instruções, aguardando-as ansiosamente. Ele está solicitando que digitemos algo. Vamos digitar nossa frase novamente, pressionando Enter ao final da linha:
<pre><code>iex(1)> "Hello, World!"
<span class="console-green">"Hello, World!"</span></code>
</pre>

Na primeira linha aqui, estamos dando ao computador uma instrução que se parece com uma frase comum. Isso porque é uma frase comum. Na linguagem dos geeks de computador, nos referimos a esse conjunto de símbolos entre aspas duplas como uma string. É mais fácil pensar nisso como uma string se você imaginar todas as partes da frase conectadas por um fio de verdade:

<figure markdown="0">
<img src="{{ site.baseurl }}/images/1/string.png" alt="String, conectado com strings!" />
<figcaption>Figure 1.1: String, conectado com strings!!</figcaption>
</figure>


O computador então recebe essa sequência, a interpreta e nos diz como a interpretou. Nesse caso, o computador está apenas repetindo nossa frase/sequência de volta para nós. O computador pode fazer muito mais do que isso, acredite. Os computadores não seriam muito bons se tudo o que fizessem fosse apenas repetir o que dizemos.

O público já está ficando impaciente. Até agora, mostramos apenas uma linha de código. Duas vezes, sim, mas ainda assim é apenas uma linha de código. E o computador está nos solicitando essa linha.

<pre><code>iex(2)></code></pre>

O computador anseia por mais entradas. O público também anseia. Felizmente para mim (e para você), o Elixir pode fazer muito mais do que apenas repetir.

<aside>

<header markdown="span">“Acabamos de ver um REPL!” “Um o quê?”</header>

Os mais nerds chamariam esse nosso “prompt” de REPL. Se esses nerds têm usado a palavra “REPL” para descrever prompts como o iex, agora você sabe o que eles querem dizer: REPL = prompt. Você sabe que isso não tem nada a ver com descer de uma altura suspenso por uma corda com duas voltas (rapel).

**“Mas, ei, REPL parece uma sigla!”**, ouço você dizer. Estrela dourada para você. É mesmo uma sigla e significa **R**ead (Ler), **E**valuate (Avaliar), **P**rint (Imprimir) e **L**oop (Ciclo).

O prompt do **iex** nos solicita uma entrada. Essa é a etapa de “leitura”. Ele vai ler nossa entrada. Assim que fornecermos a entrada, ele avalia o que fornecemos para determinar se o computador é capaz de executar nosso programa. Se for, o computador executa nosso programa e *“prints”(imprimir)* a saída do nosso programa de volta no prompt para nos mostrar o que o computador fez. E então ele nos solicita uma entrada novamente, porque está em um loop. Portanto: ler, avaliar, imprimir, repetir: REPL. E agora você já sabe!
</aside>

<aside>

<header markdown="span">Sem números nas linhas de comando do iex</header>
> Oi, sou eu de novo. Aposto que você não esperava ter notícias minhas tão cedo. Bem, aqui estamos nós de novo. Vai demorar só um minutinho. Depois, podemos voltar a aprender sobre Elixir. Prometo.
>
> Só uma observação rápida: a partir de agora, os exemplos que usarem o `iex` não terão mais números no prompt. Em vez de aparecer `iex(3)>` no próximo prompt, você verá apenas `iex>`. Isso facilita para o autor mover os exemplos de código pelo livro sem precisar renumerar as linhas `iex(3)`. Espero que você não se importe.

</aside>

</section>

<section>

##  Matemática!
Ok, então o computador consegue repetir coisas. Mas o que mais ele consegue fazer? Que tal pedirmos ao computador para fazer alguns cálculos matemáticos simples?
<pre><code>iex> 2 + 4
<span class='console-yellow'>6</span>
iex> 3 - 6
<span class='console-yellow'>-3</span>
iex> 4 * 12345
<span class='console-yellow'>49380</span>
iex> 1234 / 4 + 2 - 12 * 3
<span class='console-yellow'>274.5</span></code></pre>

Isso acalma a galera, um pouco. O computador agora não está mais apenas repetindo o que dizemos. Em vez disso, ele está calculando as equações matemáticas não tão avançadas que estamos passando para ele e, então, nos fornecendo os números corretos. Se você não está convencido de que esses são os números corretos, recomendo que pegue caneta e papel e tente resolvê-las por conta própria. Você vai descobrir que o computador está certo. Bom computador!

O público percebe que o Elixir agora foi desenvolvido para fazer mais do que simplesmente repetir o que dizemos. O Elixir também sabe fazer cálculos! Usamos aqui os símbolos `+`, `-`, `*`, e `/`, pedindo ao computador para somar, subtrair, multiplicar e dividir, nessa ordem. Você pode pensar em usar `x` para multiplicar, mas isso tem um significado diferente, como veremos mais adiante. Você deve usar `*` quando quiser multiplicar, pois é isso que o Elixir espera que você faça.


<aside>

<header markdown="span">Por que os números são amarelos, mas as cadeias de caracteres são verdes?</header>
Você deve ter notado que uma cadeia de caracteres aparece em verde no prompt do iex:
<pre>
<code>iex> "Hello World!"
<span class='console-green'>"Hello World"</span></code></pre>

Mas os números aparecem em amarelo:

<pre><code>iex> 2 + 4
<span class='console-yellow'>6</span></code></pre>

E talvez você tenha se perguntado por quê.

Bem, não há nenhuma razão específica para as cadeias de caracteres serem verdes e os números, amarelos; as cores não têm outro significado além de servirem como indicadores úteis dos diferentes tipos de dados. As cadeias de caracteres são um tipo de dado, e os números são outro. Veremos mais tipos à medida que avançarmos em nossa jornada. Essas cores diferentes apenas ajudam a diferenciar os tipos de valores que estamos vendo no prompt.
</aside>

</section>

<section>

## O que pretendemos alcançar com este livro
Bom, agora que a galera está tranquila, vamos reservar um momento para falar sobre o que este livro vai abordar e o que você vai aprender com ele.

Os primeiros 12 capítulos vão abordar alguns conceitos básicos do Elixir. Sim, parece que são muitos capítulos, mas a maioria deles é bem curta; têm apenas algumas páginas. São cerca de 50 páginas no total. Esses capítulos abordarão o que você precisa saber antes de escrever qualquer programa em Elixir de tamanho razoável e oferecem uma boa visão geral da linguagem. Eles são importantes porque construirão uma base sólida para sua experiência com o Elixir.

A partir do Capítulo 13, vamos nos concentrar na criação de programas maiores, utilizando as técnicas que aprendemos nos primeiros 12 capítulos. Vamos combinar conceitos dos capítulos anteriores e aplicá-los em conjunto; além disso, vamos conhecer ainda mais recursos que a linguagem Elixir oferece.

No final de cada capítulo, haverá um conjunto de exercícios (opcionais) que você poderá fazer, utilizando o que aprendeu no capítulo. Recomendo fortemente que você pelo menos tente resolvê-los. Se não conseguir, não se preocupe. Basta tentar novamente mais tarde.

Dito isso, vamos continuar explorando o que o Elixir pode fazer por nós, começando agora por fazer com que o Elixir memorize coisas para nós.
</section>

<section class='grouped'>

### Exercícios
- Faça com que o Elixir calcule o número de segundos em um dia multiplicando as horas do dia por 60 duas vezes. Quantos segundos há em um dia?
- Calcule a média destes números: 4, 8, 15, 16, 23 e 42.
Observação: Você pode encontrar as soluções de todos os exercícios deste livro na seção de [soluções]({{ site.baseurl }}/solutions), no final do livro.

</section>