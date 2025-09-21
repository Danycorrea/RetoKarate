Feature: Pruebas de autenticación en Demoblaze

  Background:
    * url 'https://api.demoblaze.com'

  Scenario: Preparar usuario único para todos los escenarios
    * def nuevoUsuario = 'usuario_' + java.util.UUID.randomUUID().toString().substring(0, 9)
    * def password = '12345'

    Given path 'signup'
    And request { username: '#(nuevoUsuario)', password: '#(password)' }
    When method post
    Then status 200
    And match response.length == 3


  Scenario: Intentar crear un usuario ya existente
    Given path 'signup'
    And request { username: holamichi2, password: michimiau2 }
    When method post
    Then status 200
    And match response.errorMessage == 'This user already exist.'

  Scenario: Login exitoso con usuario y contraseña correctos
    Given path 'login'
    And request { username: holamichi2, password: michimiau2 }
    When method post
    Then status 200
    * def token = response.split(':')[1].trim()
    * print 'Token extraído:', token
    * match token == '#notnull'

  Scenario: Login fallido con contraseña incorrecta
    Given path 'login'
    And request {  username: holamichi2, password: clave_incorrecta }
    When method post
    Then status 200
    And match response.errorMessage == 'Wrong password.'
