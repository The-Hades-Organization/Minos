# Minos

[English](README.md) · **Português (Brasil)**

O Minos transforma a saída do trabalho de agentes de IA numa página web para compartilhar. Ele recebe dados estruturados
(o andamento de uma orquestração, a explicação de um código ou uma proposta de implementação), valida e monta a página
HTML. Faz parte do [Hades](https://github.com/The-Hades-Organization/Hades-Skill), com CLI e app desktop em Rust.

Se esta ferramenta foi útil para você, considere deixar uma ⭐: ajuda outras pessoas a encontrá-la.

## Crates

- `crates/minos-core`: regra de negócio, sem interface.
- `crates/minos-cli`: binário `minos` (clap).
- `crates/minos-app`: view gpui exportada e binário `minos-app`.

## Estado

- **CLI:** o binário `minos` cobre os comandos do Minos do Hades (`list`, `schema`, `publish`, `link` e `open`). O
  `open <saída>` abre o link publicado, ou a página local se não houver link; o `open <saída> --local` abre sempre a
  página gerada nesta máquina e, sem o arquivo, falha e diz como gerar de novo. A paridade com a versão em TypeScript roda
  no CI e trava o merge quando diverge: 173 de 173 casos iguais.
- **App:** o `minos-app` tem as 4 telas (Publicações, Nova página, Página do time e Configurações) e é embutível no
  painel do Hades (`FerramentaEmbutida`). No detalhe de uma saída com link, o Abrir local abre a página desta máquina.
- **Ligar no Hades:** com `HADES_MINOS_IMPL=rust` (Configurações, grupo Minos), o `hades minos …` passa a chamar o
  binário `minos` do `HADES_MINOS_BIN` ou do PATH; sem o binário, o comando falha com código 69, sem voltar ao
  TypeScript. O padrão `ts` segue usando a versão em TypeScript, e a publicação pelo painel do Hades continua no TS.

## Limitações conhecidas

- **X11:** sob X11 (ou Xwayland), a tela às vezes fica no primeiro quadro ("carregando…") depois que os dados já
  chegaram: o estado da view está certo e a janela não repinta. Não aparece no Wayland nativo. O defeito é do backend
  x11 do gpui, e o Minos não tem contorno para ele.

## Capturas

O `minos-app` nos temas claro e escuro. Os dados são fictícios, montados num HOME de exemplo.

| Tela | Claro | Escuro |
| --- | --- | --- |
| Publicações, com o detalhe de uma saída aberto no painel lateral | ![Publicações, tema claro](docs/identidade/minos-publicacoes-claro.png) | ![Publicações, tema escuro](docs/identidade/minos-publicacoes-escuro.png) |
| Nova página, com a prévia de uma proposta | ![Nova página, tema claro](docs/identidade/minos-nova-claro.png) | ![Nova página, tema escuro](docs/identidade/minos-nova-escuro.png) |
| Nova página, com a fonte recusada pelo modelo | ![Nova página com recusa, tema claro](docs/identidade/minos-nova-recusa-claro.png) | ![Nova página com recusa, tema escuro](docs/identidade/minos-nova-recusa-escuro.png) |
| Página do time | ![Página do time, tema claro](docs/identidade/minos-time-claro.png) | ![Página do time, tema escuro](docs/identidade/minos-time-escuro.png) |
| Configurações | ![Configurações, tema claro](docs/identidade/minos-configuracoes-claro.png) | ![Configurações, tema escuro](docs/identidade/minos-configuracoes-escuro.png) |

## Relação com o Hades-Skill

Faz parte da reescrita em Rust das ferramentas do [Hades-Skill](https://github.com/The-Hades-Organization/Hades-Skill). O Hades-Skill continua sendo a fonte até o corte, quando passa a chamar o binário.

## Licença

MIT. Veja `LICENSE`.
