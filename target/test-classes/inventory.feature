Feature: Inventory API - gestión de productos

  Background:
    * url 'http://localhost:8080'
    * path 'api'

  Scenario: Crear un nuevo producto
    Given path 'products'
    And request
      """
      {
        "name": "Nuevo Producto",
        "price": 99.99,
        "stock": 10
      }
      """
    When method post
    Then status 201
    And match response.name == 'Nuevo Producto'
    And match response.price == 99.99
    And match response.stock == 10
    And match response.id != null

  Scenario: Obtener lista de productos
    Given path 'products'
    When method get
    Then status 200
    And match response == '#[]'          # es un array
    And match each response contains { id: '#notnull', name: '#string' }

  Scenario: Obtener un producto por id
    # primero creamos uno para asegurarnos de que existe
    Given path 'products'
    And request
      """
      {
        "name": "Producto de prueba",
        "price": 49.50,
        "stock": 5
      }
      """
    When method post
    Then status 201
    And def productId = response.id

    # ahora lo consultamos por id
    Given path 'products', productId
    When method get
    Then status 200
    And match response.id == productId
    And match response.name == 'Producto de prueba'

  Scenario: Actualizar un producto
    # crear producto
    Given path 'products'
    And request
      """
      {
        "name": "Producto Editable",
        "price": 20.00,
        "stock": 3
      }
      """
    When method post
    Then status 201
    And def productId = response.id

    # actualizar producto
    Given path 'products', productId
    And request
      """
      {
        "name": "Producto Actualizado",
        "price": 25.00,
        "stock": 8
      }
      """
    When method put
    Then status 200
    And match response.name == 'Producto Actualizado'
    And match response.price == 25.00
    And match response.stock == 8

  Scenario: Eliminar un producto
    # crear producto
    Given path 'products'
    And request
      """
      {
        "name": "Producto a Eliminar",
        "price": 10.00,
        "stock": 1
      }
      """
    When method post
    Then status 201
    And def productId = response.id

    # eliminar
    Given path 'products', productId
    When method delete
    Then status 204

  Scenario: Validar esquema de respuesta JSON de un producto
    Given url 'http://localhost:8080'
    And path 'api', 'products', 1
    When method get
    Then status 200

    # Aserción de esquema (schema validation)
    And match response ==
      """
      {
        id: '#number',
        nombre: '#string',
        cantidad: '#number'
      }
      """