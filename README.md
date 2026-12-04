# 💜 Senamora — Banco de Dados

Bem-vindo ao banco de dados do **Senamora**! 💘

Este projeto foi desenvolvido para armazenar e organizar as informações de uma plataforma de relacionamentos, conectando pessoas por meio de curtidas, interesses e matches. 🫶

## 🛠️ Tecnologias
- MySQL
- SQL

## 🗄️ Estrutura do Banco

O banco de dados possui **6 tabelas principais**:

| Tabela | Descrição |
|---|---|
| `usuarios` 👤 | Armazena os dados e perfis dos usuários. |
| `preferencias` 💕 | Guarda as preferências de relacionamento. |
| `interesses` 🎯 | Lista os interesses disponíveis. |
| `usuario_interesses` 🔗 | Relaciona usuários aos seus interesses. |
| `curtidas` ❤️ | Registra as curtidas e ações entre usuários. |
| `matches` 💑 | Armazena as conexões entre usuários que deram match. |

## ✨ Funcionalidades

- Cadastro e armazenamento de usuários.
- Perfil com informações pessoais, localização e biografia.
- Preferências de gênero e faixa etária.
- Cadastro de interesses pessoais.
- Sistema de curtidas.
- Registro de matches.
- Relacionamento entre tabelas com chaves estrangeiras.
- Exclusão automática de registros relacionados (`ON DELETE CASCADE`).

## 🎨 Interesses disponíveis

O banco já conta com alguns interesses iniciais:

🎵 Música • 🎬 Filmes • 📺 Séries • ✈️ Viagens • 🍳 Culinária • ⚽ Esportes • 💪 Academia • 📚 Leitura • 🎮 Games • 💻 Tecnologia • 📸 Fotografia • 🐾 Animais • 💃 Dança • 🎨 Arte • 🌿 Natureza

## 🚀 Como utilizar

1. Abra o MySQL Workbench ou outro gerenciador MySQL.
2. Execute o arquivo SQL do projeto.
3. O banco `Senamora` será criado automaticamente.
4. As tabelas e os interesses iniciais estarão prontos para uso!

## 🔍 Consultas disponíveis

O script também possui consultas para visualizar os usuários cadastrados e suas informações.

## 🔐 Observação

As senhas dos usuários devem ser armazenadas utilizando **hash seguro**, nunca em texto puro. Evite também consultar ou exibir senhas em ambientes de produção.

---

Feito com 💜 para o **Senamora**.

*Conectando pessoas, criando histórias e aproximando corações.* 💘
