# ============================================================================
# STEP DEFINITIONS PARA TESTES DE FUNCIONÁRIOS
# ============================================================================
# Este arquivo contém as definições de steps do Cucumber para testar
# operações CRUD (Create, Read, Update, Delete) de funcionários via API REST
# ============================================================================

# ============================================================================
# CENÁRIO 1: CONSULTAR LISTA DE FUNCIONÁRIOS (GET)
# ============================================================================

# Step: "Dado que o usuário consulte informações de Funcionários"
# Prepara o ambiente para realizar uma consulta de funcionários
Dado('que o usuário consulte informações de Funcionários') do
  # Define a variável de instância @getlist como referência ao módulo Employee
  # O módulo Employee é configurado em base_url.rb e inclui HTTParty
  @getlist = Employee
  
  # Define a URL do endpoint que será usado para buscar a lista de funcionários
  # A URL base já está configurada no módulo Employee como 'http://dummy.restapiexample.com/api/v1'
  @get_url = '/employees'
end

# Step: "Quando ele realizar a pesquisa"
# Executa a requisição GET para buscar a lista de funcionários
Quando('ele realizar a pesquisa') do
  # Realiza uma requisição HTTP GET usando o módulo Employee
  # @getlist.get(@get_url) faz uma chamada GET para '/employees'
  # A resposta é armazenada em @list_employee, que conterá:
  # - code: código de status HTTP (ex: 200)
  # - message: mensagem de status (ex: 'OK')
  # - body: corpo da resposta em formato JSON (já parseado)
  begin
    # Tenta realizar a requisição GET
    @list_employee = @getlist.get(@get_url)
  rescue StandardError => e
    # Se ocorrer algum erro (ex: conexão, timeout), levanta uma exceção descritiva
    raise "Erro ao realizar a pesquisa de funcionários: #{e.message}"
  end
end

# Step: "Então uma lista de funcionários deve retornar"
# Valida se a resposta da API está correta
Então('uma lista de funcionários deve retornar') do
  # Verifica se a resposta foi recebida (não é nil)
  # Se @list_employee for nil, significa que a requisição falhou
  expect(@list_employee).not_to be_nil, "A resposta da API não foi recebida"
  
  # Verifica se o código de status HTTP da resposta é 200 (sucesso)
  # eql é um matcher do RSpec que verifica igualdade estrita
  # expect(@list_employee.code).to eql 200, "Esperado código 200, mas recebido: #{@list_employee.code}"
  expect(@list_employee.code).to eql(200)
  
  # Verifica se a mensagem de status é 'OK', indicando que a requisição foi bem-sucedida
  expect(@list_employee.message).to eql 'OK', "Esperada mensagem 'OK', mas recebida: #{@list_employee.message}"
end

# ============================================================================
# CENÁRIO 2: CADASTRAR NOVO FUNCIONÁRIO (POST)
# ============================================================================

# Step: "Dado que o usuário cadastre um novo funcionário"
# Prepara o ambiente para criar um novo funcionário
Dado('que o usuário cadastre um novo funcionário') do
  # Define a variável de instância @create como referência ao módulo Employee
  # Será usada para fazer a requisição POST
  @create = Employee
end

# Step: "Quando ele enviar as informações do funcionário"
# Envia os dados do funcionário para a API através de uma requisição POST
Quando('ele enviar as informações do funcionário') do
  # Define o nome do funcionário que será cadastrado
  @name = 'Alisson Silva'
  
  # Define o salário do funcionário (valor numérico)
  @salary = 55000
  
  # Define a idade do funcionário (valor numérico)
  @age = 31

  # Realiza uma requisição HTTP POST para criar um novo funcionário
  # @create.post('/create', body: {...}) envia os dados para o endpoint '/create'
  # O body contém um hash com os dados do funcionário que é convertido para JSON
  # Nota: A API dummy.restapiexample.com espera os campos: name, salary, age
  begin
    # Tenta realizar a requisição POST com os dados do funcionário
    @create_employee = @create.post('/create', body: {
      "name": @name,      # Nome do funcionário
      "salary": @salary,  # Salário do funcionário
      "age": @age         # Idade do funcionário
    }.to_json)  # Converte o hash Ruby para formato JSON string
  rescue StandardError => e
    # Se ocorrer algum erro (ex: conexão, timeout), levanta uma exceção descritiva
    raise "Erro ao cadastrar funcionário: #{e.message}"
  end
end

# Step: "Então esse funcionário deve ser cadastrado com sucesso"
# Valida se o funcionário foi cadastrado corretamente
Então('esse funcionário deve ser cadastrado com sucesso') do
  # Verifica se a resposta foi recebida (não é nil)
  expect(@create_employee).not_to be_nil, "A resposta da API não foi recebida"
  
  # Verifica se o código de status HTTP da resposta é 200 (sucesso)
  expect(@create_employee.code).to eql 200, "Esperado código 200, mas recebido: #{@create_employee.code}"
  
  # Verifica se a resposta contém o campo 'status'
  expect(@create_employee['status']).not_to be_nil, "Campo 'status' não encontrado na resposta"
  
  # Verifica se o status na resposta JSON é 'success'
  # @create_employee é um objeto HTTParty que permite acesso direto aos campos JSON
  expect(@create_employee['status']).to eql 'success', "Esperado status 'success', mas recebido: #{@create_employee['status']}"
  
  # Verifica se a mensagem de retorno é a esperada
  expect(@create_employee['message']).to eql 'Successfully! Record has been added.'
  
  # Verifica se a resposta contém o campo 'data'
  expect(@create_employee['data']).not_to be_nil, "Campo 'data' não encontrado na resposta"
  
  # Verifica se o nome retornado na resposta é o mesmo que foi enviado
  # A resposta da API está em @create_employee['data']['name']
  # Tenta primeiro com 'name', depois com 'employee_name' (compatibilidade com diferentes versões da API)
  name_field = @create_employee['data']['name'] || @create_employee['data']['employee_name']
  expect(name_field).to eql @name, "Nome não confere. Esperado: #{@name}, Recebido: #{name_field}"
  
  # Verifica se o salário retornado é o mesmo que foi enviado
  # Tenta primeiro com 'salary', depois com 'employee_salary' (compatibilidade)
  # .to_s converte o número para string, pois a API pode retornar como string
  salary_field = @create_employee['data']['salary'] || @create_employee['data']['employee_salary']
  expect(salary_field.to_s).to eql @salary.to_s, "Salário não confere. Esperado: #{@salary}, Recebido: #{salary_field}"
  
  # Verifica se a idade retornada é a mesma que foi enviada
  # Tenta primeiro com 'age', depois com 'employee_age' (compatibilidade)
  # .to_s converte o número para string, pois a API pode retornar como string
  age_field = @create_employee['data']['age'] || @create_employee['data']['employee_age']
  expect(age_field.to_s).to eql @age.to_s, "Idade não confere. Esperado: #{@age}, Recebido: #{age_field}"
end

# ============================================================================
# CENÁRIO 3: ATUALIZAR INFORMAÇÕES DE FUNCIONÁRIO (PUT)
# ============================================================================

# Step: "Dado que o usuário altere informações de um funcionário"
# Prepara o ambiente para atualizar um funcionário existente
Dado('que o usuário altere informações de um funcionário') do
  # Define a variável de instância @request como referência ao módulo Employee
  # Será usada para fazer as requisições GET (buscar funcionário) e PUT (atualizar)
  @request = Employee
end

# Step: "Quando ele enviar novas informações"
# Busca um funcionário existente e atualiza suas informações
Quando('ele enviar novas informações') do
  # Define o novo nome do funcionário
  @name = 'Alisson Silva Atualizado'
  
  # Define o novo salário do funcionário
  @salary = 60000
  
  # Define a nova idade do funcionário
  @age = 32

  begin
    # Primeiro, busca a lista de funcionários para obter um ID válido
    # @request.get('/employees') retorna a lista de funcionários
    employees_response = @request.get('/employees')
    
    # Verifica se a requisição foi bem-sucedida
    if employees_response.code != 200
      raise "Erro ao buscar funcionários. Código: #{employees_response.code}"
    end
    
    # Verifica se a resposta contém dados
    if employees_response['data'].nil? || employees_response['data'].empty?
      raise "Nenhum funcionário encontrado na lista para atualizar"
    end
    
    # ['data'][0]['id'] acessa o primeiro funcionário da lista e pega seu ID
    # Nota: Isso assume que existe pelo menos um funcionário na lista
    employee_id = employees_response['data'][0]['id']
    
    # Verifica se o ID foi obtido com sucesso
    if response.body.nil? || response.body.empty? 
      raise "Não foi possível obter o ID do funcionário"
    end
    
    # Realiza uma requisição HTTP PUT para atualizar o funcionário
    # A URL inclui o ID do funcionário: "/update/#{employee_id}"
    # O body contém os novos dados do funcionário em formato JSON
    @update_employee = @request.put("/update/#{employee_id}", body: {
      "name": @name,      # Novo nome do funcionário
      "salary": @salary,  # Novo salário do funcionário
      "age": @age         # Nova idade do funcionário
    }.to_json)  # Converte o hash para JSON
  rescue StandardError => e
    # Se ocorrer algum erro, levanta uma exceção descritiva
    raise "Erro ao atualizar funcionário: #{e.message}"
  end
end

# Step: "Então as informações serão alteradas"
# Valida se as informações do funcionário foram atualizadas corretamente
Então('as informações serão alteradas') do
  # Verifica se a resposta foi recebida (não é nil)
  expect(@update_employee).not_to be_nil, "A resposta da API não foi recebida"
  
  # Verifica se o código de status HTTP da resposta é 200 (sucesso)
  expect(@update_employee.code).to eql 200, "Esperado código 200, mas recebido: #{@update_employee.code}"
  
  # Verifica se a resposta contém o campo 'status'
  expect(@update_employee['status']).not_to be_nil, "Campo 'status' não encontrado na resposta"
  
  # Verifica se o status na resposta JSON é 'success'
  expect(@update_employee['status']).to eql 'success', "Esperado status 'success', mas recebido: #{@update_employee['status']}"
  
  # Verifica se a mensagem de retorno é a esperada
  expect(@update_employee['message']).to eql 'Successfully! Record has been updated.'
  
  # Verifica se a resposta contém o campo 'data'
  expect(@update_employee['data']).not_to be_nil, "Campo 'data' não encontrado na resposta"
  
  # Verifica se o nome foi atualizado corretamente
  # Tenta primeiro com 'name', depois com 'employee_name' (compatibilidade)
  name_field = @update_employee['data']['name'] || @update_employee['data']['employee_name']
  expect(name_field).to eql @name, "Nome não confere. Esperado: #{@name}, Recebido: #{name_field}"
  
  # Verifica se o salário foi atualizado corretamente
  # Tenta primeiro com 'salary', depois com 'employee_salary' (compatibilidade)
  # .to_s converte para string para comparação
  salary_field = @update_employee['data']['salary'] || @update_employee['data']['employee_salary']
  expect(salary_field.to_s).to eql @salary.to_s, "Salário não confere. Esperado: #{@salary}, Recebido: #{salary_field}"
  
  # Verifica se a idade foi atualizada corretamente
  # Tenta primeiro com 'age', depois com 'employee_age' (compatibilidade)
  # .to_s converte para string para comparação
  age_field = @update_employee['data']['age'] || @update_employee['data']['employee_age']
  expect(age_field.to_s).to eql @age.to_s, "Idade não confere. Esperado: #{@age}, Recebido: #{age_field}"
end

# ============================================================================
# CENÁRIO 4: DELETAR FUNCIONÁRIO (DELETE)
# ============================================================================

# Step: "Dado que o usuário delete o cadastro de um funcionário"
# Prepara o ambiente para deletar um funcionário
Dado('que o usuário delete o cadastro de um funcionário') do
  # Define a variável de instância @request como referência ao módulo Employee
  @request = Employee
  
  begin
    # Busca a lista de funcionários para obter um ID válido
    employees_response = @request.get('/employees')
    
    # Verifica se a requisição foi bem-sucedida
    if employees_response.code != 200
      raise "Erro ao buscar funcionários. Código: #{employees_response.code}"
    end
    
    # Verifica se a resposta contém dados
    if employees_response['data'].nil? || employees_response['data'].empty?
      raise "Nenhum funcionário encontrado na lista para deletar"
    end
    
    # Verifica se existe pelo menos dois funcionários na lista
    if employees_response['data'].length < 2
      raise "É necessário pelo menos 2 funcionários na lista para deletar. Encontrados: #{employees_response['data'].length}"
    end
    
    # ['data'][1]['id'] pega o ID do segundo funcionário da lista (índice 1)
    # Nota: Isso assume que existe pelo menos dois funcionários na lista
    employee_id = employees_response['data'][1]['id']
    
    # Verifica se o ID foi obtido com sucesso
    
      raise "Não foi possível obter o ID do funcionário para deleção"
    end
    
    # Monta a URL do endpoint de deleção com o ID do funcionário
    # A URL será no formato: "/delete/123" (onde 123 é o ID do funcionário)
    @delete_url = "/delete/#{employee_id}"
  rescue StandardError => e
    # Se ocorrer algum erro, levanta uma exceção descritiva
    raise "Erro ao preparar deleção de funcionário: #{e.message}"
  end
end

# Step: "Quando ele enviar a identificação única"
# Executa a requisição DELETE para remover o funcionário
Quando('ele enviar a identificação única') do
  begin
    # Realiza uma requisição HTTP DELETE para remover o funcionário
    # @request.delete(@delete_url) envia a requisição DELETE para a URL montada
    # A resposta é armazenada em @delete_employee
    @delete_employee = @request.delete(@delete_url)
  rescue StandardError => e
    # Se ocorrer algum erro (ex: conexão, timeout), levanta uma exceção descritiva
    raise "Erro ao deletar funcionário: #{e.message}"
  end
end

# Step: "Então esse funcionário deve ser deletado do sistema"
# Valida se o funcionário foi deletado com sucesso
Então('esse funcionário deve ser deletado do sistema') do
  # Verifica se a resposta foi recebida (não é nil)
  expect(@delete_employee).not_to be_nil, "A resposta da API não foi recebida"
  
  # Verifica se o código de status HTTP da resposta é 200 (sucesso)
  expect(@delete_employee.code).to eql 200, "Esperado código 200, mas recebido: #{@delete_employee.code}"
  
  # Verifica se a resposta contém o campo 'status'
  expect(@delete_employee['status']).not_to be_nil, "Campo 'status' não encontrado na resposta"
  
  # Verifica se o status na resposta JSON é 'success'
  expect(@delete_employee['status']).to eql 'success', "Esperado status 'success', mas recebido: #{@delete_employee['status']}"
  
  # Verifica se a mensagem de retorno é a esperada
  expect(@delete_employee['message']).to eql 'Successfully! Record has been deleted'
end

# ============================================================================
# CÓDIGO COMENTADO (VERSÃO ANTERIOR)
# ============================================================================
# Abaixo está o código antigo comentado para referência histórica
# Este código não é executado, mas pode ser útil para entender a evolução
# ============================================================================

# # ---------------------GET-------------------------
# 
# # Dado('que o usuario consulte informacoes de Funcionarios') do
# #     @getlist = Employee_Requests.new
# #     @put_url = '/update/' + @getlist.find_employee["data"][0]['id'].to_s
# # end
# 
# #  Quando('ele realizar a pesquisa') do
# #      @list_employee = @getlist.find_employee
# #  end
# 
# #  Então('uma lista de funcionarios deve ser retornada') do
# #     expect(@list_employee.code).to eql 200
# #     expect(@list_employee.message).to eql 'OK'
# #   end
# 
# # # ---------------------------POST-------------------------------------------------
# 
# # Dado('que o usuario cadastre um novo funcinario') do
# #     @create = Employee_Requests.new
# #     @assert = Assertions.new
# 
# # Quando('ele enviar as informacoes do funcinario') do
# 
# #      @create_employee = @create.create_employee(DATABASE[:name][:name1], DATABASE[:salary][:salary1], DATABASE[:age][:age1])
# #      puts @create_employee
# # end
# #     # @create_employee = HTTParty.post(@post_url, body: {
# #     #     "id": 29,
# #     #     "employee_name": "Alisson Silva",
# #     #     "employee_salary": 55000,
# #     #     "employee_age": 31,
# #     #     "profile_image": "",
# #     # }.to_json)
# 
# #     # puts @create_employee
# 
# # Entao('esse funcinario deve ser cadastrado com sucesso') do
# #     @assert.request_sucess(@create_employee.code, @create_employee.message)
# #     expect(@create_employee["status"]).to eql 'success'
# #     expect(@create_employee["message"]).to eql "Successfully! Record has been added."
# #     expect(@create_employee["data"]['employee_name']).to eql @name
# #     expect(@create_employee["data"]['employee_salary']).to eql (@salary)
# #     expect(@create_employee["data"]['employee_age']).to eql (@age)
# # end
# 
# # # -----------------------------PUT-----------------------------------------------
# 
# # Dado('que o usuário altere informações de um funcionário') do
# #    @request = Employee_Requests.new
# # end
# 
# # Quando('ele enviar novas informações') do
# #    @update_employee = @request_update_employee(@request.find_employee['data'][0]['id'], 'Alisson Silva', 55000, 31)
# #    puts @update_employee
# 
# #     if response.code == 429
# #       retry_after = response.headers['retry-after'] || 5
# #       puts "Recebido 429. Aguardando #{retry_after} segundos..."
# #       sleep retry_after.to_i
# #       response = HTTParty.put(@put_url, :headers => { 'Content-Type': 'application/json' }, body: {
# #         "employee_name": "Alisson Silva",
# #         "employee_salary": 55000,
# #         "employee_age": 31,
# #         "profile_image": "",
# #       }.to_json)
# #   end
# 
# #   @update_employee = response
# #   puts(@update_employee)
# # end
# 
# 
# # Então('as informações serão alteradas') do
# #     expect(@update_employee.code).to eql 200
# #     expect(@update_employee.message).to eql 'OK'   
# #     expect(@update_employee["status"]).to eql 'success'
# #     expect(@update_employee["message"]).to eql "Successfully! Record has been updated."
# #     expect(@update_employee["data"]['employee_name']).to eql 'Alisson Silva'
# #     expect(@update_employee["data"]['employee_salary']).to eql (55000)
# #     expect(@update_employee["data"]['employee_age']).to eql (31)
# # end
# 
# # # -----------------------------DELETE-----------------------------------------------
# 
# # Dado('que o usuário delete o cadastro de um funcionário') do
# #     @get_employee = HTTParty.get('http://dummy.restapiexample.com/api/v1/employees', :headers => { 'Content-Type': 'application/json' })
# #     sleep 2
# #     @delete_url = 'http://dummy.restapiexample.com/api/v1/delete/' + @get_employee["data"][1]['id'].to_s
# # end
# 
# # Quando('ele enviar a identificação unica') do
# #     @delete_employee = @request.delete_employee(@request.find_employee['data'][1]['id'])
# 
# #     if @delete_employee.code == 429
# #       retry_after = @delete_employee.headers['retry-after'] || 5
# #         puts "Recebido 429. Aguardando #{retry_after} segundos..."
# #         sleep retry_after.to_i
# #         @delete_employee = HTTParty.delete(@delete_url, :headers => { 'Content-Type': 'application/json' })
# #     end
# 
# # #   @update_employee = @delete_employee
# #   puts(@update_employee)
# # end
# 
# # Então('esse funcionário deve ser deletado do sistema') do
# #     expect(@delete_employee.code).to eql 200
# #     expect(@delete_employee.message).to eql 'OK'   
# #     expect(@delete_employee["status"]).to eql 'success'
# #     expect(@delete_employee["data"]).to eql '2'
# #     expect(@delete_employee["message"]).to eql "Successfully! Record has been deleted"
# # end
