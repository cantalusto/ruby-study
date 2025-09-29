# 💰 Calculadora de Imposto de Renda (IRPF) - Brasil

![Ruby on Rails](https://img.shields.io/badge/Ruby_on_Rails-7-CC0000?style=for-the-badge&logo=rubyonrails&logoColor=white)
![Ruby](https://img.shields.io/badge/Ruby-3.x-CC342D?style=for-the-badge&logo=ruby&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-38B2AC?style=for-the-badge&logo=tailwind-css&logoColor=white)

##  

Uma aplicação moderna desenvolvida em **Ruby on Rails 7** com interface elegante em **TailwindCSS** que calcula o **Imposto de Renda Pessoa Física (IRPF)** conforme as regras vigentes no Brasil. A ferramenta simplifica o cálculo tributário para pessoas físicas, proporcionando simulações precisas de impostos a pagar ou valores a restituir.

## 🎯 Objetivo do Projeto

Criar uma solução intuitiva e confiável para:

- **🧮 Cálculos Automatizados:** Automatizar cálculos complexos de IRPF
- **📊 Simulações em Tempo Real:** Visualização imediata do impacto tributário
- **🎓 Educação Financeira:** Auxiliar no entendimento do sistema tributário brasileiro
- **💼 Planejamento Pessoal:** Facilitar o planejamento financeiro anual

## ✨ Funcionalidades Principais

### 🧮 **Cálculo Completo do IRPF**
- **Tabela Progressiva 2024:** Implementação das alíquotas vigentes
- **Deduções Legais:** Cálculo de dependentes, previdência e despesas médicas
- **Simulação de Cenários:** Análise de diferentes situações tributárias
- **Base de Cálculo:** Definição precisa da base de cálculo do imposto

### 💻 **Interface Moderna e Intuitiva**
- **Design Responsivo:** Experiência otimizada para desktop e mobile
- **Formulários Inteligentes:** Validação em tempo real dos dados inseridos
- **Resultados Detalhados:** Breakdown completo do cálculo tributário
- **Visualização Clara:** Apresentação organizada das informações

### 📊 **Relatórios e Análises**
- **Comparativo de Cenários:** Análise entre diferentes rendas e situações
- **Histórico de Cálculos:** Armazenamento para consultas futuras
- **Exportação de Dados:** Possibilidade de salvar resultados
- **Gráficos Visuais:** Representação gráfica da composição tributária

## 🛠️ Stack Tecnológica

### **Backend Robusto**
- **Framework:** Ruby on Rails 7
- **Linguagem:** Ruby 3.x
- **Banco de Dados:** PostgreSQL
- **Arquitetura:** MVC tradicional

### **Frontend Moderno**
- **Estilização:** TailwindCSS
- **Responsividade:** Design mobile-first
- **Interatividade:** Hotwire/Stimulus
- **Componentes:** View Components

### **Infraestrutura**
- **Web Server:** Puma
- **Asset Pipeline:** Propshaft
- **Testes:** RSpec e Capybara
- **Deploy:** Configuração para principais plataformas

## 🚀 Implementação Rápida

### ⚡ **Pré-requisitos**
- Ruby 3.2.0+
- Rails 7.0.0+
- PostgreSQL 12+
- Node.js (para assets)

### 🛠️ **Configuração em 4 Passos**

1. **Clone o Repositório:**
```bash
git clone https://github.com/cantalusto/ruby-study.git
cd ruby-study
```

2. **Instalação de Dependências:**
```bash
bundle install
yarn install
```

3. **Configuração do Banco:**
```bash
rails db:create db:migrate
```

4. **Execução da Aplicação:**
```bash
rails server
```

5. **Acesso:**
```
http://localhost:3000
```

### 🔧 **Variáveis de Ambiente**
Configure seu `database.yml` para o PostgreSQL:
```yaml
development:
  adapter: postgresql
  encoding: unicode
  database: irpf_calculator_development
  pool: 5
  username: seu_usuario
  password: sua_senha
```

## 📋 Fluxo de Utilização

### 1. **Inserção de Dados**
- Renda mensal bruta
- Número de dependentes
- Despesas médicas e educacionais
- Contribuições previdenciárias

### 2. **Processamento Automático**
- Cálculo da base de cálculo
- Aplicação da tabela progressiva
- Deduções legais aplicadas
- Cálculo do imposto devido

### 3. **Resultados Detalhados**
- 📊 Alíquota efetiva aplicada
- 💰 Valor total do imposto
- 📈 Comparativo com meses anteriores
- 🎯 Projeções para o ano

## 🏗️ Arquitetura do Sistema

```
irpf_calculator/
├── app/
│   ├── controllers/          # Lógica das requisições
│   ├── models/              # Regras de negócio e cálculos
│   ├── views/               # Templates e componentes
│   └── assets/              # Estilos e JavaScript
├── config/
│   ├── database.yml         # Configuração do PostgreSQL
│   └── routes.rb           # Definição de endpoints
├── db/
│   └── migrate/            # Migrações do banco
└── spec/                   # Testes automatizados
```

## 💰 Regras de Cálculo Implementadas

### **Tabela Progressiva 2024**
- Até R$ 2.112,00: Isento
- De R$ 2.112,01 até R$ 2.826,65: 7,5%
- De R$ 2.826,66 até R$ 3.751,05: 15%
- De R$ 3.751,06 até R$ 4.664,68: 22,5%
- Acima de R$ 4.664,68: 27,5%

### **Deduções Aplicadas**
- Dependentes: R$ 189,59 por dependente
- Previdência Oficial: Integralmente dedutível
- Despesas Médicas: Dentro dos limites legais

## 👨‍💻 Autor

**Lucas Cantarelli Lustosa**

[![GitHub](https://img.shields.io/badge/GitHub-Ruby_Study-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/cantalusto/ruby-study)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Lucas_Cantarelli-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/lucas-cantarelli-lustosa-aab5492ba/)

---
