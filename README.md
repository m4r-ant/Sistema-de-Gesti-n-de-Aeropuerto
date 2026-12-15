# Sistema de gestión de aeropuerto

API REST académica para gestionar vuelos, aeronaves, puertas de embarque, personas, pasajeros, reservas, equipaje y check-in. Usa Java 21, Spring Boot, Spring Data JPA y PostgreSQL. El perfil `demo` levanta una base H2 en memoria con datos ficticios.

## Ejecutar la demo

Con un JDK 21 y acceso a Maven Central para descargar dependencias:

```bash
sh mvnw spring-boot:run -Dspring-boot.run.profiles=demo
```

En Windows PowerShell, ejecuta `./mvnw.cmd spring-boot:run '-Dspring-boot.run.profiles=demo'`.

En otra terminal:

```bash
curl http://127.0.0.1:8080/api/vuelos
curl http://127.0.0.1:8080/api/aeronaves
curl http://127.0.0.1:8080/api/puertas
```

El vuelo de prueba `DEMO101` aparece con su aeronave y puerta. Los datos de la demo se reinician al detener el proceso. El servidor de demo escucha únicamente en el equipo local.

## Recursos REST

| Recurso | Ruta |
| --- | --- |
| Vuelos | `/api/vuelos` |
| Aeronaves | `/api/aeronaves` |
| Puertas de embarque | `/api/puertas` |
| Personas | `/api/personas` |
| Pasajeros | `/api/pasajeros` |
| Reservas | `/api/reservas` |
| Equipaje | `/api/equipajes` |
| Check-in | `/api/checkin` |

Los controladores implementan listado, consulta por ID, creación y eliminación. Las relaciones se representan mediante identificadores en los DTO.

## Ejecutar con PostgreSQL

Crea una base vacía llamada `aeropuerto`. Configura `DB_URL`, `DB_USER` y `DB_PASSWORD` en el entorno y ejecuta `sh mvnw spring-boot:run`. La URL predeterminada es `jdbc:postgresql://localhost:5432/aeropuerto`. Hibernate crea o actualiza el esquema local.

Usa la aplicación como entorno local de prácticas. Los endpoints permiten acceso sin iniciar sesión.

## Pruebas

Ejecuta `sh mvnw test` (o `./mvnw.cmd test` en PowerShell). La prueba de integración usa el perfil de demostración y comprueba que el vuelo de ejemplo se puede consultar con sus relaciones.
