# language: pt
 
Funcionalidade: Pesquisar Funcionarios
    Para averiguar informações
    O usuario do sistema
    Deseja poder consultar informacoes dos funcionarios

    Cenario: Buscar informacoes de funcinario
        Dado que o usuario consulte informacoes de Funcionarios
        Quando ele realizar a pesquisa
        Entao uma lista de funcionarios deve ser retornada

    @cenario_dois
    # ruby -> cucumber --tags=@cenario_dois
    Cenario: Cadastrar novo funcinario
        Dado que o usuario cadastre um novo funcinario
        Quando ele enviar as informacoes do funcinario
        Entao esse funcinario deve ser cadastrado com sucesso
    

