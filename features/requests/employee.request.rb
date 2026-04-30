# ============================================================================
# CLASSE EMPLOYEE_REQUESTS
# ============================================================================
# Esta classe encapsula os métodos para realizar requisições HTTP relacionadas
# a funcionários. Ela utiliza o módulo Employee (definido em base_url.rb) que
# inclui HTTParty e já possui a configuração da URL base e headers.
# ============================================================================

class Employee_Requests

    # Método para buscar a lista de funcionários
    # Retorna a resposta HTTP da API contendo todos os funcionários
    def find_employee
        # Realiza uma requisição GET para o endpoint '/employees'
        # O módulo Employee já tem a URL base configurada
        # Retorna um objeto HTTParty com a resposta da API
        Employee.get('/employees')
    end

    # Método para criar um novo funcionário
    # Parâmetros:
    #   - name: String com o nome do funcionário
    #   - salary: Integer com o salário do funcionário
    #   - age: Integer com a idade do funcionário
    # Retorna a resposta HTTP da API com os dados do funcionário criado
    def create_employee(name, salary, age)
        # Realiza uma requisição POST para o endpoint '/create'
        # O body contém os dados do funcionário em formato JSON
        # Nota: Esta implementação usa 'employee_name', 'employee_salary', 'employee_age'
        # que são os campos esperados pela API dummy.restapiexample.com
        Employee.post('/create', body: {
            "employee_name": name,      # Nome do funcionário
            "employee_salary": salary,  # Salário do funcionário
            "employee_age": age,        # Idade do funcionário
            "profile_image": "",        # Campo opcional para imagem de perfil (vazio)
        }.to_json)  # Converte o hash Ruby para formato JSON string
    end

    # Método para atualizar um funcionário existente
    # Parâmetros:
    #   - id: Integer ou String com o ID do funcionário a ser atualizado
    #   - name: String com o novo nome do funcionário
    #   - salary: Integer com o novo salário do funcionário
    #   - age: Integer com a nova idade do funcionário
    # Retorna a resposta HTTP da API com os dados atualizados do funcionário
    def update_employee(id, name, salary, age)
        # Realiza uma requisição PUT para o endpoint '/update/{id}'
        # O ID é concatenado na URL para identificar qual funcionário atualizar
        # O body contém os novos dados do funcionário em formato JSON
        Employee.put('/update/' + id.to_s, body: {
            "employee_name": name,      # Novo nome do funcionário
            "employee_salary": salary,  # Novo salário do funcionário
            "employee_age": age,        # Nova idade do funcionário
            "profile_image": "",        # Campo opcional para imagem de perfil (vazio)
            }.to_json)  # Converte o hash para JSON
        end

    # Método para deletar um funcionário
    # Parâmetros:
    #   - id: Integer ou String com o ID do funcionário a ser deletado
    # Retorna a resposta HTTP da API confirmando a deleção
    def delete_employee(id)
        # Realiza uma requisição DELETE para o endpoint '/delete/{id}'
        # O ID é concatenado na URL para identificar qual funcionário deletar
        # .to_s garante que o ID seja convertido para string
        Employee.delete('/delete/' + id.to_s)
    end
end
