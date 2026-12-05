# Tyraniker

Jogo top-down de sobrevivência em 2D feito em **Godot 4**, inspirado em *Eu Sou a Lenda* (Richard Matheson) e na estética de *Hylics 2*.

O mundo foi tomado por criaturas interdimensionais e você é o único humano que restou. De dia, explore o bairro atrás de suprimentos; de noite, defenda sua casa e a própria sanidade até ser resgatado.

**[Jogue no navegador](https://nickyrzzdev.github.io/tyraniker/)**

![Captura de tela](docs/img/captura.png)

## Como jogar

| Tecla | Ação |
|---|---|
| WASD | andar |
| Shift ou botão direito do mouse | correr |
| Espaço | atacar com o machado |
| E | consertar a barricada (gasta madeira) |
| Q | salgar a barricada para repelir as criaturas (gasta sal) |

- **Objetivo:** sobreviver a 3 noites.
- **Dia:** colete madeira e sal grosso, procure o machado e volte para casa antes de escurecer.
- **Noite:** conserte as barricadas, use sal grosso para repelir as criaturas e mantenha a sanidade acima de zero. O rádio ajuda a recuperá-la.
- **Derrota:** a sanidade chega a zero ou as três barricadas caem.

Os detalhes das mecânicas estão no [mini-GDD](docs/GDD.md).

## Como executar o projeto

1. Instale o [Godot 4](https://godotengine.org/download) (versão usada: 4.7.2).
2. Clone o repositório:
   ```bash
   git clone https://github.com/nickyrzzdev/tyraniker.git
   ```
3. No Godot, clique em **Import**, escolha o arquivo `project.godot` dentro de `game-tyraniker/` e abra o projeto.
4. Aperte **F5** para rodar.

## Estrutura do projeto

```
tyraniker/
├── docs/             site (GitHub Pages), build web em docs/jogo, GDD e referências
└── game-tyraniker/
    ├── cenas/        cenas (.tscn)
    ├── codigos/      scripts GDScript
    ├── efeitos/      shaders 2D
    └── recursos/     sprites, tilesets, sons e fontes
```

## Tecnologias

- Godot 4 (GDScript)
- GitHub Projects (cronograma com Roadmap) e GitHub Pages (site de divulgação)

## Gestão do projeto

O planejamento está no GitHub Projects, com as tarefas organizadas em issues e milestones por fase (Pré-produção, Protótipo, Arte e Shaders, Polimento e GitHub Pages). Os commits seguem o padrão `feat:`, `fix:`, `art:`, `docs:` e `chore:`, e cada tarefa foi desenvolvida numa branch própria com Pull Request.

## Créditos

Todos os assets de terceiros vêm do [itch.io](https://itch.io). A lista completa, com autor e licença de cada um, está em [referencias.md](docs/referencias.md) e na seção Créditos do [site](https://nickyrzzdev.github.io/tyraniker/).

Música do rádio: DavidKBD, licença CC BY 4.0.

Inspiração visual: [Hylics 2](https://mason-lindroth.itch.io/hylics-2), de Mason Lindroth. Nenhum asset do jogo original foi reutilizado.

## Autora

Nicole Kyrstien Pontes de Souza