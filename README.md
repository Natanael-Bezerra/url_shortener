# 🔗 URL Shortener

Um encurtador de URL desenvolvido em Ruby on Rails com PostgreSQL.

## 🚀 Funcionalidades

- ✅ Encurtamento de URLs
- ✅ Sistema de autenticação de usuários
- ✅ Redirecionamento automático
- ✅ Interface com Tailwind CSS
- ✅ Cada usuário gerencia apenas seus próprios links

## 🛠️ Tecnologias

- **Backend:** Ruby on Rails 8.0.3
- **Database:** PostgreSQL
- **Frontend:** Tailwind CSS
- **Autenticação:** Bcrypt

## 📋 Requisitos Atendidos

- [x] Unicidade nos códigos dos links
- [x] Todo link pertence a um usuário
- [x] Redirecionamento para link original
- [x] Autenticação obrigatória
- [x] Usuários não podem manusear links de outros usuários

## 🏃‍♂️ Como executar

```bash
# Instalar dependências
bundle install

# Criar banco de dados
rails db:create
rails db:migrate

# Criar usuário inicial (opcional)
rails console
User.create!(email: "admin@exemplo.com", password: "senha123")

# Executar servidor
rails server -p 5000
