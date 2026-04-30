module Employee
  include HTTParty
  base_uri 'http://dummy.restapiexample.com/api/v1'
  format :json
  headers 'Content-Type' => 'application/json', 'Authorization' => 'Bearer SEU_TOKEN_AQUI'
end
