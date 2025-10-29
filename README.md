# 🧰 Suporte Técnico - Script de Automação para Windows

Um script em **Batch (.bat)** para auxiliar técnicos de suporte na **resolução rápida de problemas de rede, impressoras e sistema** no Windows.

---

## 📋 Funcionalidades

O script centraliza diversas ferramentas e comandos administrativos úteis, organizados em um menu simples:

### 🕸️ Rede
- Ver informações completas da rede (`ipconfig /all`)  
- Limpar cache DNS (`ipconfig /flushdns`)  
- Testar conexão com servidor (`ping`)  
- Resetar configurações de rede (`netsh winsock reset`)  
- Exibir rotas de rede (`route print`)

### 🖨️ Impressoras
- Corrigir erros comuns:
  - **0x0000011b**
  - **0x00000bcb**
  - **0x00000709**
- Reiniciar o serviço de spooler de impressão

### 💻 Sistema
- Reiniciar computador  
- Corrigir lentidão (limpeza de cache, SFC, ajustes visuais, compactação do sistema, etc.)  
- Atualizar diretivas de grupo (`gpupdate /force`)  
- Listar processos com maior uso de CPU  
- Liberar acesso a compartilhamentos de rede  
- Atualizar pacotes via **Winget**

---

## ⚙️ Pré-requisitos

- Sistema operacional: **Windows 10 ou Windows 11**
- Executar o script **como Administrador**
- Ter o **Winget** instalado (para a função de atualização de pacotes)

---

## 🚀 Como usar

1. **Baixe** o arquivo `suporte_tecnico.bat`  
2. **Clique com o botão direito** e selecione **“Executar como administrador”**  
3. Escolha a opção desejada digitando o número correspondente  
4. Siga as instruções exibidas na tela  

---

## 🧾 Menu Principal

```text
========= SUPORTE TECNICO =========
0 - Sair
1 - Rede 
2 - Impressoras 
3 - Sistema 
===================================
