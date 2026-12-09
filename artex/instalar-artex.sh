#!/bin/bash
# instalar-artex.sh — prepara o ARTEX dentro do Codespaces (minha-vm)
# O que este script faz:
#   1. Confere se o Docker está disponível (o ARTEX precisa dele).
#   2. Baixa o código do ARTEX (fork comunitário BaaRai/ARTEX) para a pasta ARTEX.
#   3. Mostra os próximos passos. A instalação em si é interativa:
#      rode ./install.sh dentro da pasta ARTEX e escolha a opção "all-Docker".
#
# AVISO LEGAL: o ARTEX executa ferramentas ofensivas de verdade.
# Use SOMENTE contra sistemas seus ou com autorização por escrito do dono.
# Atacar o que não é seu é crime.

set -e

echo "== ARTEX — preparação =="

if ! command -v docker >/dev/null 2>&1; then
  echo "ERRO: Docker não encontrado neste Codespace."
  echo "Verifique se o .devcontainer/devcontainer.json tem o recurso docker-in-docker"
  echo "e recrie o Codespace (Code > Codespaces > Create codespace on main)."
  exit 1
fi

if ! docker info >/dev/null 2>&1; then
  echo "ERRO: o Docker está instalado, mas não está respondendo."
  echo "Tente de novo em 1 minuto, ou recrie o Codespace."
  exit 1
fi

echo "Docker OK."

if [ -d "ARTEX" ]; then
  echo "A pasta ARTEX já existe — atualizando o código..."
  cd ARTEX && git pull --ff-only || echo "Não foi possível atualizar (sem problema, seguindo com o código atual)."
  cd ..
else
  echo "Baixando o código do ARTEX (pode demorar alguns minutos)..."
  git clone https://github.com/BaaRai/ARTEX.git
fi

echo ""
echo "== Pronto para instalar =="
echo "Agora rode estes dois comandos, um de cada vez:"
echo ""
echo "  cd ARTEX"
echo "  ./install.sh"
echo ""
echo "Quando o instalador perguntar, escolha a opção all-Docker (a mais rápida)."
echo "Depois, o painel abre na porta 8787 — o Codespaces mostra um aviso"
echo "para abrir no navegador. Lá você cria a senha de admin e coloca a"
echo "chave da IA (Anthropic ou OpenAI) na página de configuração do LLM."
echo "Sem a chave, a parte de exploração por IA não funciona."
echo ""
echo "Guia completo em português: artex/ARTEX.md"
