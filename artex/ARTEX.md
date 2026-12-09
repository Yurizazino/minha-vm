# ARTEX no Codespaces (minha-vm)

## O que é

O ARTEX é uma plataforma de **teste de invasão (pentest) com agentes de IA**: você escreve um objetivo em linguagem natural (ex.: "verifica se meu site expõe dados sensíveis") e ele planeja e executa testes de segurança de verdade, usando ferramentas como nmap, nuclei, sqlmap e hydra. No fim, entrega um relatório com as falhas encontradas e a prova de cada uma.

## ⚠️ Regra de ouro (leia antes de usar)

O ARTEX executa **ataques de verdade**. Use **somente contra sistemas seus ou com autorização por escrito do dono**. Atacar um sistema que não é seu é crime. Isso vale também para testar "só pra ver se funciona".

## O que você precisa

1. Este Codespace aberto (Linux na nuvem, grátis, sem cartão).
2. **Docker funcionando** — já vem configurado no `.devcontainer` deste repositório. Se o script reclamar que não achou o Docker, recrie o Codespace.
3. **Uma chave de API de IA** — dá pra usar **de graça**, sem cartão (veja o passo 5 abaixo). Sem uma chave configurada, a parte de exploração por IA não funciona. Não coloque a chave em nenhum arquivo do GitHub: ela vai só na página de configuração do painel do ARTEX.
4. Paciência: a primeira instalação baixa uma imagem de uns 8,5 GB e pode levar de 30 a 60 minutos.

## Limites do plano grátis (importante)

- O Codespaces grátis tem **60 horas por mês** e a máquina é fraquinha (2 processadores). O ARTEX é pesado: rode **um teste por vez** e pare o Codespace quando terminar para economizar horas.
- O Codespace **para sozinho depois de 30 minutos sem uso**. Testes longos podem ser interrompidos — prefira alvos pequenos no começo.
- Depois de 30 dias parado, o Codespace pode ser apagado. O código do ARTEX fica salvo neste repositório, então é só instalar de novo.

## Passo a passo

### 1. Abrir o Codespace

No celular: abra https://github.com/Yurizazino/minha-vm, toque em **Code > Codespaces > Create codespace on main** e espere abrir o VS Code no navegador. Ou use o link direto: https://codespaces.new/Yurizazino/minha-vm

### 2. Preparar o ARTEX

No terminal do VS Code (menu **Terminal > New Terminal**), rode:

```bash
bash artex/instalar-artex.sh
```

Ele confere o Docker e baixa o código do ARTEX para a pasta `ARTEX`.

### 3. Instalar

```bash
cd ARTEX
./install.sh
```

Quando perguntar, escolha a opção **all-Docker** (a mais rápida). Aguarde o build terminar — é a parte demorada.

### 4. Abrir o painel

Quando terminar, o ARTEX fica no endereço da porta **8787**. O Codespaces mostra um aviso "Your application running on port 8787 is available" — toque em **Open in Browser**.

Na primeira vez, o painel pede para criar a **senha de admin**. Anote essa senha.

### 5. Colocar a chave da IA (de graça)

O ARTEX aceita qualquer endpoint compatível com a API da OpenAI, então dá pra usar uma chave **grátis** no lugar da paga. A forma mais leve pro Codespaces é a **Groq**:

1. No navegador, crie uma conta em console.groq.com/keys — só com e-mail, **sem cartão** — e copie a chave grátis.
2. No painel do ARTEX, vá na página de **configuração do LLM** e configure o endpoint da Groq com essa chave.
3. O plano grátis tem limite (cerca de 30 requisições por minuto), mas dá pra aprender e testar de boa.

Alternativas no mesmo esquema: **Google AI Studio** (plano grátis do Gemini) e os **modelos grátis do OpenRouter**.

Outra opção 100% grátis e sem chave é o **Ollama** (o modelo de IA roda dentro da própria máquina, apontando para `http://ollama:11434/v1`). Mas ele é pesado: um modelo de 7 bilhões de parâmetros pede uns 6 a 8 GB de memória, e o Codespaces grátis só tem 2 processadores — vai ficar muito lento. Só vale a pena numa máquina mais forte.

### 6. Criar seu primeiro teste

1. Crie uma tarefa (task) com o **alvo** (um site ou servidor **seu**) e o **objetivo** da avaliação.
2. Escolha a categoria da tarefa e inicie.
3. Acompanhe o progresso ao vivo no painel.
4. Revise as descobertas, os comandos executados e os registros antes de concluir qualquer coisa.

Comece com um alvo pequeno e simples, como um site estático seu, para aprender como o painel funciona antes de testar qualquer coisa maior.

## Se der erro

- **"Docker não encontrado"**: recrie o Codespace. O Docker só existe porque o `.devcontainer` deste repositório ativa o recurso docker-in-docker.
- **Build travado ou sem espaço**: o Codespaces grátis tem pouco disco. Apague a pasta `ARTEX` e tente de novo, ou use um alvo menor. Não adianta rodar o instalador duas vezes ao mesmo tempo.
- **Painel não abre na porta 8787**: na aba **Ports** do VS Code, confira se a porta 8787 está na lista e toque no ícone de abrir no navegador.

## Para parar e economizar horas

Em https://github.com/codespaces, ache o seu Codespace e toque em **Stop**. Ou só feche: ele para sozinho depois de 30 minutos sem uso.
