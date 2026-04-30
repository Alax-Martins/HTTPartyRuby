# HTTPartyRuby - Testes de API para Funcionários

Este projeto utiliza **Ruby**, **Cucumber** e **HTTParty** para realizar testes automatizados em uma API REST de gerenciamento de funcionários. Ele cobre operações CRUD (Create, Read, Update, Delete) para validar o comportamento da API.

---

## 📋 Funcionalidades

- **Consultar lista de funcionários (GET)**: Verifica se a API retorna corretamente a lista de funcionários.
- **Cadastrar novo funcionário (POST)**: Testa o cadastro de um novo funcionário na API.
- **Atualizar informações de um funcionário (PUT)**: Valida a atualização de dados de um funcionário existente.
- **Deletar funcionário (DELETE)**: Testa a exclusão de um funcionário da API.

---

## 🛠️ Tecnologias Utilizadas

- **Ruby**: Linguagem de programação principal.
- **Cucumber**: Framework para testes BDD (Behavior-Driven Development).
- **HTTParty**: Biblioteca para realizar requisições HTTP.
- **RSpec**: Utilizado para validações e asserções nos testes.

---

## 📂 Estrutura do Projeto

```plaintext
HTTPartyRuby/
├── features/
│   ├── bdd/
│   │   └── employee.feature   # Cenários de teste escritos em Gherkin
│   ├── step_definitions/
│   │   └── [employee.rb](http://_vscodecontentref_/0)        # Definições dos steps do Cucumber
│   └── support/
│       └── base_url.rb        # Configuração da URL base e cabeçalhos da API
└── Gemfile                    # Dependências do projeto


