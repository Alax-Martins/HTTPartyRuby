Dado('que o usuario consulte informacoes de Funcionarios') do
    @get_url = 'http://dummy.restapiexample.com/api/v1/employees'
end

Quando('ele realizar a pesquisa') do
    @list_employee = HTTParty.get(@get_url)
end

Entao('uma lista de funcionarios deve retornar') do
    expect(@list_employee.code).to eql 200
    expect(@list_employee.message).to eql 'OK'
end

# ----------------------------------------------------------------------------

Dado('que o usuario cadastre um novo funcinario') do
    @post_url = 'http://dummy.restapiexample.com/api/v1/create'
end

Quando('ele enviar as informacoes do funcinario') do
    @create_employee = HTTParty.post(@post_url, body: {
        "id": 29,
        "employee_name": "Alisson",
        "employee_salary": 45000,
        "employee_age": 30,
        "profile_image": "",
    }.to_json)

    puts @create_employee
end

Entao('esse funcinario deve ser cadastrado com sucesso') do
    puts @create_employee.code
    puts @create_employee.message
    puts @create_employee["status"]
    puts @create_employee["message"]
    puts @create_employee['data']["employee_name"]
end
   