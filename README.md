# 🐸 Magic Spells

Um duelo mágico local para dois jogadores. Depois de descobrir que Epstheus o traiu com sua esposa, Godfrey o desafia para um confronto na arena. Controle um dos goblins, lance feitiços e vença o duelo.

## ✨ Sobre o jogo

Godfrey e Epstheus são goblins com sprites e animações próprios. Cada rodada distribui uma sequência de poderes; use movimento e ataques para acertar o oponente, proteger-se ou controlar a arena.

Obstáculos surgem no começo de cada rodada. São gerados de 2 a 4, em posições aleatórias, e desaparecem junto com o projétil que os atingir.

## 🎮 Controles

| Jogador | Mover | Atacar |
| --- | --- | --- |
| **Godfrey** | `W` / `S` | `Espaço` |
| **Epstheus** | `↑` / `↓` | `←` |

Segure o botão de ataque ao usar pedra para ajustar o ângulo do disparo.

## 🔮 Feitiços

- **Fogo e água:** projéteis que atravessam a arena.
- **Terra:** dispara pedras em dois ângulos; elas podem ricochetear nas bordas superior e inferior.
- **Raio:** um disparo veloz que deixa centelhas pelo caminho.
- **Vento:** cria um escudo temporário para bloquear um golpe.

Projéteis de jogadores diferentes se anulam quando colidem. Acertar o adversário encerra a rodada e marca um ponto.

## ▶️ Como jogar

1. Abra o projeto no **Godot Engine 4**.
2. Execute `scenes/ui/start_screen.tscn` (ou pressione **F6** nessa cena).
3. Pressione `Espaço` ou `←` para começar.

## 🧩 Estrutura do projeto

```text
scenes/
├── game/       # Partida, pontuação e regras da rodada
├── maps/       # Arena e obstáculos
├── players/    # Jogador, movimento e ataques
├── spells/     # Feitiços, projéteis e gerenciamento de poderes
└── ui/         # Tela inicial e interface da partida
assets/         # Sprites e imagens
```

## 🛠️ Tecnologias

- Godot Engine 4
- GDScript
- Multiplayer local no mesmo teclado

Feito para duelos rápidos, feitiços caóticos e revanche imediata. ⚡
