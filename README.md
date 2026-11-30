# Automatización de Pruebas de APIs - Karate Framework

Proyecto de automatización de pruebas funcionales para servicios REST sobre la API pública **Restful-Booker**, implementando el ciclo completo CRUD (`POST`, `GET`, `PUT`, `DELETE`) con manejo dinámico de variables (ID de reserva y token de autenticación) y validación de esquemas JSON.

## Tecnologías Utilizadas
* **Java:** JDK 17
* **Framework de Pruebas:** Karate Framework 1.4.1 (JUnit 5)
* **Gestor de Dependencias:** Apache Maven

## Estructura del Proyecto
* `src/test/java/booking/booking.feature`: Escenarios Gherkin con las peticiones HTTP y aserciones.
* `src/test/java/booking/BookingTest.java`: Runner de ejecución JUnit 5.
* `src/test/resources/karate-config.js`: Configuración global de la `baseUrl`.

## Ejecución de las Pruebas
1. Clonar el repositorio:
   git clone <URL-DE-TU-REPOSITORIO>
2. Ejecutar las pruebas desde terminal o mediante Maven:
   mvn test
3. Visualizar el reporte HTML generado en:
   target/karate-reports/karate-summary.html
