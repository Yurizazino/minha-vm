# Minha VM — GitHub Codespaces (grátis, sem cartão)

Uma máquina virtual Linux na nuvem, que abre no navegador do celular.
Sem PC, sem cartão.

## O que já vem instalado

- Ubuntu Linux
- Node.js 22
- Python 3.12
- Java 17
- Git, curl e ferramentas básicas

## Como abrir (pelo celular)

1. Abra este repositório no GitHub: https://github.com/Yurizazino/minha-vm
2. Toque no botão verde **Code**
3. Toque na aba **Codespaces**
4. Toque em **Create codespace on main**
5. Espere 1 a 2 minutos. Vai abrir o VS Code no navegador, com terminal embaixo.

Link direto para criar: https://codespaces.new/Yurizazino/minha-vm

## Como usar o terminal

No VS Code, toque em **Terminal > New Terminal** (no menu).
Aí é um Linux normal, por exemplo:

```
node --version
python3 --version
ls
pwd
```

## Regras do plano grátis (importante)

- **60 horas por mês grátis**, na máquina de 2 processadores. Passou disso, ele só para — não cobra nada, porque não tem cartão cadastrado.
- O Codespace **para sozinho depois de 30 minutos sem usar** e dura no máximo 12 horas ligado direto. É só criar de novo.
- Depois de 30 dias parado, ele pode ser apagado. **Salve o que for importante no GitHub**: no terminal, use `git add .`, `git commit` e `git push`, ou use o botão de Source Control do VS Code.
- Não é Windows: não roda programa .exe nem jogo de Windows. É Linux, para terminal, sites, bots, scripts e programação.

## Para parar e economizar horas

No GitHub, vá em https://github.com/codespaces, ache o seu codespace e toque em **Stop**. Ou feche e espere os 30 minutos — ele para sozinho.


## ARTEX (pentest com IA)

O repositório agora tem um guia em `artex/ARTEX.md` e um script `artex/instalar-artex.sh`. Para usar, abra o Codespace e rode `bash artex/instalar-artex.sh`.

**Aviso:** use somente contra sistemas próprios ou com autorização por escrito.
