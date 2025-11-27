# language:en
# encoding: UTF-8

@run @regressive
Feature: Autenticação de Usuário

  Background:
    * def headers = read('file:src/test/java/serveRest/domain/headers.yaml')
    * def config = read('file:src/test/java/serveRest/domain/config.yaml')
    * def url_auth = config.url_auth
    * def cadastro = call read('file:src/test/java/serveRest/features/post-usuarios.feature@serverRest-1') { }
    * def emailCadastrado = cadastro.result.email
    * def passwordCadastrado = cadastro.result.password

  @run
  Scenario Outline: Gerar token de acesso válido
    * def body =
    """
    {
      "email": "#(emailCadastrado)",
      "password": "#(passwordCadastrado)"
    }
    """
    Given url url_auth
    And path "/login"
    And headers headers.headers_auth
    And request body
    And retry until responseStatus == <status>
    When method POST
    Then status <status>
    And match response contains { "authorization": "#notnull" }
    * def token = response.authorization
    * print 'TOKEN =>', token

    Examples:
      | status |
      | 200    |
