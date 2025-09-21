# Proyecto de Automatización de Pruebas - Demoblaze API

Este proyecto contiene pruebas automatizadas para la API de Demoblaze utilizando el framework Karate.

## Descripción

El proyecto implementa pruebas automatizadas para verificar la funcionalidad de autenticación de la API de Demoblaze, incluyendo:
- Registro de usuarios
- Inicio de sesión
- Manejo de errores en la autenticación

## Tecnologías Utilizadas

- Karate Framework
- Gradle
- Java


## Casos de Prueba

Los escenarios de prueba incluidos son:

1. Creación de usuario único
2. Intento de crear un usuario ya existente
3. Login exitoso con credenciales correctas
4. Login fallido con contraseña incorrecta


## Ejecución de Pruebas

Para ejecutar las pruebas, use el siguiente comando:

```bash
./gradlew clean test
```

## Reportes

Los reportes de las pruebas ejecutas se encuentran en:
- `reports/karate-reports/karate-summary.html`

