# Trabalhos de Computação Gráfica — POV-Ray

Atividades da disciplina de Computação Gráfica. Todas as cenas foram modeladas e renderizadas com o [POV-Ray](https://www.povray.org/).

| Pasta | Trabalho | Tema |
|-------|----------|------|
| [`palhaco`](palhaco) | Exercício | Palhaço com sólidos básicos |
| [`trabalho1`](trabalho1) | T2a | Reflexão infinita em espelhos paralelos |
| [`trabalho2`](trabalho2) | T2b | Flor com rotação e escala |
| [`trabalho3`](trabalho3) | T2c | Abelhas: composição com várias abelhas criadas por `union` |
| [`trabalho4`](trabalho4) | T2d | Emoção: composição de cena |
| [`trabalho5`](trabalho5) | T2e | Intersecção: prisma de estrela com esferas |
| [`trabalho6`](trabalho6) | T2g | Animação da câmera e queda da pétala da rosa |

---

## Exercício: palhaço

Rosto de palhaço montado só com sólidos básicos do POV-Ray, sobre um piso quadriculado:
- **cabeça:** esfera branca;
- **olhos e nariz:** esferas pequenas, pretas e vermelha;
- **corpo:** caixa laranja (`box`);
- **gola:** cilindro vermelho (`cylinder`);
- **chapéu:** cone amarelo (`cone`).

- Código: [`palhaco/palhaco.pov`](palhaco/palhaco.pov)

![Palhaço](palhaco/palhaco.png)

## T2a: Reflexão infinita em espelhos paralelos

**Enunciado:** um sólido sendo refletido infinitamente por 2 espelhos. Entregar um PDF contendo a imagem e o código que a gera.

- Código: [`trabalho1/trabalho.pov`](trabalho1/trabalho.pov)

![T2a](trabalho1/trabalho1.png)

## T2b: Flor com rotação e escala

**Enunciado:** a imagem é de uma flor com as pétalas inclinadas, em ângulo, perfazendo os 360°, e um centro de outra cor.

- Código: [`trabalho2/trabalho2.pov`](trabalho2/trabalho2.pov)

![T2b](trabalho2/trabalho2.png)

## T2c: Abelhas

**Enunciado:** entregar um PDF contendo o nome do/a aluno/a, a imagem e o código em POV-Ray que constrói um objeto "abelha" e o clona em diversas situações diferentes (tamanho, posição, rotação).

- Código: [`trabalho3/trabalho3.pov`](trabalho3/trabalho3.pov)

![T2c](trabalho3/trabalho3.png)

## T2d: Emoção, composição de cena

**Enunciado:** o/a discente deve escolher uma emoção e representá-la a partir da união e composição dos sólidos já utilizados. São avaliadas a clareza da representação da emoção, a qualidade da composição, a iluminação e a criatividade no uso dos sólidos, das texturas e das operações.

Deve ser entregue um PDF contendo o nome do aluno, a emoção, a imagem criada e o código que a gera.

- Emoção: **insegurança**
- Código: [`trabalho4/trabalho4.pov`](trabalho4/trabalho4.pov)

![T2d](trabalho4/trabalho4.png)

## T2e: Intersecção

**Enunciado:** construir o prisma de uma estrela (via `prism`, usando o GeoGebra para identificar os pontos). Depois, criar o sólido que é a intersecção entre esse prisma e duas esferas, uma à frente e outra atrás do prisma, tangentes pelas pontas da estrela.

O documento entregue deve ser um PDF de no máximo 5 MB, contendo o nome do/a aluno/a, a imagem gerada e o código em POV-Ray que gera a imagem.

- Código: [`trabalho5/trabalho5.pov`](trabalho5/trabalho5.pov)

![T2e](trabalho5/trabalho5.png)

## T2g: Animação da câmera e queda da pétala da rosa

**Enunciado:** entregar um arquivo ZIP contendo:
- o arquivo `.pov` com a cena;
- o arquivo `.ini` com o controle da animação;
- o arquivo `.mp4` da animação.

Arquivos:
- Cena: [`trabalho6/trabalho6.pov`](trabalho6/trabalho6.pov)
- Controle da animação: [`trabalho6/trabalho6.ini`](trabalho6/trabalho6.ini)
- Vídeo: [`trabalho6/trabalho6.mp4`](trabalho6/trabalho6.mp4)

![T2g](trabalho6/trabalho6.gif)

---

## Como renderizar

Para uma imagem estática:

```bash
povray +W800 +H600 +A trabalho2/trabalho2.pov
```

Para a animação (gera os quadros e depois junta tudo em um vídeo com o ffmpeg):

```bash
cd trabalho6
povray trabalho6.ini
ffmpeg -framerate 30 -i trabalho6%03d.png -c:v libx264 -pix_fmt yuv420p trabalho6.mp4
```
