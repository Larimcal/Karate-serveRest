# language:pt-br
# encoding: UTF-8

@run @regressive
Feature: Cadastro de usuários

  Background:
    * def headers = read('file:src/test/java/serveRest/domain/headers.yaml')
    * def config = read('file:src/test/java/serveRest/domain/config.yaml')
    * def url_usuario = config.url_usuario
    * def FakeData = Java.type('serveRest.support.FakeData')
    * def nome = FakeData.getNome()
    * def email = FakeData.getEmail()
    * def senha = FakeData.getSenha()

  Scenario Outline: <cenario>
    * def body =
    """
    {
    "nome": "<nome>",
    "email": "<email>",
    "password": "<password>",
    "administrador": "<administrador>"
    }
    """
    Given url url_usuario
    And path "/usuarios"
    And headers headers.headers_usuario
    And request body
    When method POST
    Then status <status>
    And match response contains
    """
    {
    "message": "<message>",
    "_id": #notnull,
    }
    """
    * def result =
    """
        {
          "nome": "<nome>",
          "email": "<email>",
          "password": "<password>",
          "_id": "<response._id>"
        }
        """
    * print 'RESULT =>', result

  @serverRest-1
    Examples:
      | cenario                                          | nome    | email                  | password | administrador | message                        | status |
      | Validar cadastro de usuário com dados válidos    | #(nome) | #(email)               | #(senha) | true          | Cadastro realizado com sucesso | 201    |

  @serverRest-2
    Examples:
      | cenario                                          | nome    | email                  | password | administrador | message                        | status |
      | Validar cadastro de usuário com dados válidos    | #(nome) | #(email)               | #(senha) | false         | Cadastro realizado com sucesso | 201    |

  Scenario Outline: <cenario>
    * def body =
    """
    {
    "nome": "<nome>",
    "email": "<email>",
    "password": "<password>",
    "administrador": "<administrador>"
    }
    """
    Given url url_usuario
    And path "/usuarios"
    And headers headers.headers_usuario
    And request body
    When method POST
    Then status <status>
    And match response contains
    """
    {
    "nome": "<response_nome>",
    "email": "<response_email>",
    "password": "<response_password>",
    "administrador": "<response_administrador>"
    }
    """

  @serverRest-3
    Examples:
      | cenario                                           |  nome  | email    | password    | administrador | response_nome                 | response_email                 | response_password                 | response_administrador                   | status |
      | Validar cadastro de usuário com campos vazios     |        |          |             |               | nome não pode ficar em branco | email não pode ficar em branco | password não pode ficar em branco | administrador deve ser 'true' ou 'false' | 400    |
