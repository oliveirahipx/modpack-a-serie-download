# Modpack A Série (Minecraft 1.20.1 Forge)

Modpack de sobrevivência inspirado no pack da "Minecraft: A Série". São 68 mods: ProjectE, OreSpawn (Craziness Awakened), heróis (Palladium e Powerborne Heroes), Mekanism, AE2, masmorras, chefes, magia e outros.

Os mods não ficam neste repositório. O `baixar-mods.bat` baixa cada um direto do Modrinth ou do CurseForge oficial e confere se o arquivo é exatamente o que foi testado. A lista completa está em `mods.json`.

## Como instalar

1. **Baixe este repositório.** Clique no botão verde **Code** → **Download ZIP** e descompacte o arquivo.
2. **Baixe os mods.** Dê dois cliques em **`baixar-mods.bat`**. Ele cria a pasta `mods` com os 68 mods. Se o Windows avisar que o arquivo é desconhecido, clique em "Mais informações" → "Executar assim mesmo".
3. **Abra o Minecraft 1.20.1 puro uma vez.** Chegue ao menu e feche.
4. **Instale o Forge 1.20.1-47.4.28.** Tem que ser essa versão. Instalador oficial:
   https://maven.minecraftforge.net/net/minecraftforge/forge/1.20.1-47.4.28/forge-1.20.1-47.4.28-installer.jar
   Abra o instalador (precisa de Java, por exemplo o Temurin 17, em adoptium.net), deixe marcado **Install client** e clique em OK.
5. **Copie para a pasta do jogo.** É a pasta onde ficam `saves` e `logs`. No launcher oficial ela fica em `%appdata%\.minecraft`. Copie para lá:
   - a pasta `mods`;
   - o `options.txt`, se quiser o jogo em português com distância de renderização 8. Ele substitui as suas configurações atuais.
6. **Reserve memória.** Nas opções da instalação do Forge, troque o `-Xmx2G` dos argumentos da JVM por `-Xmx6G` (PC de 16 GB) ou `-Xmx5G` (PC de 8 GB).
7. **Jogue.** A primeira abertura demora alguns minutos.

## Cuidados

- **Não use OptiFine.** Ele quebra o jogo junto com o Embeddium, o mod de desempenho que já vem no pack. Não use uma versão "Forge + OptiFine". Se aparecer um arquivo com "OptiFine" no nome dentro de `mods`, tire de lá.
- **Não acrescente outros mods.** Para jogar junto, todo mundo precisa da mesma pasta `mods`.

## Deu erro?

Mande `logs/latest.log` (da pasta do jogo) e um print da tela de erro.

## O que foi testado

- **Servidor:** o Forge 1.20.1-47.4.28 sobe com o pack sem erro de carregamento.
- **Jogo:** foi testado em um PC com bastante memória. O jogo abriu, criou o mundo e entrou nele.
- **Não testado:** PCs de 8 GB e a placa GTX 1650.

## Créditos

Todos os mods pertencem aos seus autores e são baixados das páginas oficiais deles no Modrinth e no CurseForge.
