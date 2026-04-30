# language: pt

Funcionalidade: Pesquisar Funcionários
  Para averiguar informações
  O usuário do sistema
  Deseja poder consultar informações dos funcionários

  @cenario_um
  Cenário: Buscar informações de funcionário
    Dado que o usuário consulte informações de Funcionários
    Quando ele realizar a pesquisa
    Então uma lista de funcionários deve retornar
    # cucumber --tags=@cenario_um

  @cenario_dois
  Cenário: Cadastrar novo funcionário
    Dado que o usuário cadastre um novo funcionário
    Quando ele enviar as informações do funcionário
    Então esse funcionário deve ser cadastrado com sucesso

  @cenario_tres
  Cenário: Alterar informações cadastrais
    Dado que o usuário altere informações de um funcionário
    Quando ele enviar novas informações
    Então as informações serão alteradas

  @cenario_quatro
  Cenário: Deletar cadastro de funcionário
    Dado que o usuário delete o cadastro de um funcionário
    Quando ele enviar a identificação única
    Então esse funcionário deve ser deletado do sistema

