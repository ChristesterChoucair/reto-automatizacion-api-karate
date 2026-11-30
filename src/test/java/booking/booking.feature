Feature: Pruebas automatizadas CRUD sobre la API Restful-Booker

    Background:
      * url baseUrl
      * configure charset = null
      * configure headers = { Accept: 'application/json', 'Content-Type': 'application/json' }


  Scenario: Flujo completo de creacion, consulta, actualizacion y eliminacion de una reserva
    # 1. POST - Obtener token de autenticacion (necesario para PUT y DELETE)
    Given path 'auth'
    And request { "username": "admin", "password": "password123" }
    When method post
    Then status 200
    And match response.token == '#string'
    * def authToken = response.token

    # 2. POST - Crear una nueva reserva y capturar el ID dinamico
    Given path 'booking'
    And request
      """
      {
        "firstname": "Carlos",
        "lastname": "Gomez",
        "totalprice": 250,
        "depositpaid": true,
        "bookingdates": {
          "checkin": "2026-12-01",
          "checkout": "2026-12-10"
        },
        "additionalneeds": "Desayuno"
      }
      """
    When method post
    Then status 200
    And match response ==
      """
      {
        "bookingid": "#number",
        "booking": {
          "firstname": "Carlos",
          "lastname": "Gomez",
          "totalprice": 250,
          "depositpaid": true,
          "bookingdates": {
            "checkin": "2026-12-01",
            "checkout": "2026-12-10"
          },
          "additionalneeds": "Desayuno"
        }
      }
      """
    * def bookingId = response.bookingid

    # 3. GET - Consultar la reserva creada usando el ID dinamico
    Given path 'booking', bookingId
    When method get
    Then status 200
    And match response.firstname == 'Carlos'
    And match response.lastname == 'Gomez'
    And match response.totalprice == 250

    # 4. PUT - Actualizar la reserva existente usando el ID dinamico y el Token
    Given path 'booking', bookingId
    And header Cookie = 'token=' + authToken
    And request
      """
      {
        "firstname": "Carlos",
        "lastname": "Gomez",
        "totalprice": 320,
        "depositpaid": false,
        "bookingdates": {
          "checkin": "2026-12-01",
          "checkout": "2026-12-15"
        },
        "additionalneeds": "Cena incluida"
      }
      """
    When method put
    Then status 200
    And match response.totalprice == 320
    And match response.depositpaid == false
    And match response.additionalneeds == 'Cena incluida'

    # 5. DELETE - Eliminar la reserva usando el ID dinamico
    Given path 'booking', bookingId
    And header Cookie = 'token=' + authToken
    When method delete
    Then status 201

    # 6. GET - Verificar que la reserva eliminada ya no existe (404 Not Found)
    Given path 'booking', bookingId
    When method get
    Then status 404
