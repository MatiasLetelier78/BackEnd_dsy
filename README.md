# 🏡 Junta de Vecinos Zaror — Backend

[![Java](https://img.shields.io/badge/Java-17-orange.svg)](https://www.oracle.com/java/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.3.5-brightgreen.svg)](https://spring.io/projects/spring-boot)
[![Docker](https://img.shields.io/badge/Docker-Compose-blue.svg)](https://www.docker.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Backend desarrollado en **Spring Boot** bajo una arquitectura de microservicios para la aplicación móvil (Android / Frontend) de la **Junta de Vecinos Zaror**.

---

## 🏗️ Arquitectura de Microservicios

El sistema se divide en tres microservicios independientes, cada uno con su propia base de datos H2 persistente:

| Microservicio | Puerto (Local) | Puerto (Emulador Android) | Descripción |
|---|---|---|---|
| **`usuarios-service`** | `8083` | `10.0.2.2:8083` | Gestión de usuarios, autenticación y roles. |
| **`reservas-service`** | `8081` | `10.0.2.2:8081` | Gestión y aprobación de reservas de espacios comunitarios. |
| **`finanzas-service`** | `8082` | `10.0.2.2:8082` | Control de ingresos, gastos y cálculo de saldo financiero. |

---

## 👥 Usuarios de Prueba Precargados

El `usuarios-service` inicializa automáticamente cuentas de prueba la primera vez que arranca (Contraseña para todas: `Junta1234`):

| Perfil | Correo Electrónico |
|---|---|
| 👤 **Vecino** | `vecino@junta.cl` |
| 📋 **Secretaría** | `secretaria@junta.cl` |
| 💰 **Tesorería** | `tesoreria@junta.cl` |

*Nota: Las nuevas cuentas creadas desde el registro de la app asignan automáticamente el perfil de Vecino.*

---

## 🚀 Pasos para Ejecutar

**Requisitos previos:** 
* JDK 17 y Maven 3.9+ (si ejecutas con Maven)
* Docker & Docker Compose (si ejecutas con contenedores)

### Opción A: Levantar con Docker Compose (Recomendado 🐳)
En la raíz del proyecto, ejecuta:
```bash
docker compose up --build -d
```
Para detener los servicios:
```bash
docker compose down
```

### Opción B: Levantar manualmente con Maven ☕
Abre tres terminales independientes y ejecuta en cada carpeta:
```bash
# Terminal 1: Usuarios
cd usuarios-service && mvn spring-boot:run     # Puerto 8083

# Terminal 2: Reservas
cd reservas-service && mvn spring-boot:run     # Puerto 8081

# Terminal 3: Finanzas
cd finanzas-service && mvn spring-boot:run     # Puerto 8082
```

> **Consola H2 Database:** Puedes acceder a las consolas H2 en `http://localhost:port/h2-console` (ej. `http://localhost:8081/h2-console`).
> * **JDBC URL:** `jdbc:h2:file:./data/reservasdb` (o `finanzasdb` / `usuariosdb`)
> * **Usuario:** `sa`
> * **Contraseña:** *(en blanco)*

---

## 📂 Estructura del Repositorio

```text
backend/
├── usuarios-service/     # Microservicio de Usuarios (Spring Boot :8083)
├── reservas-service/     # Microservicio de Reservas (Spring Boot :8081)
├── finanzas-service/     # Microservicio de Finanzas (Spring Boot :8082)
├── docker-compose.yml    # Orquestador Docker
├── start_all_backend.bat # Script de inicio rápido en Windows
└── README.md
```

---

## 🔌 Resumen de Endpoints Principales

### Usuarios (`/api/usuarios`)
* `POST /api/usuarios/registro` — Registrar nuevo vecino.
* `POST /api/usuarios/login` — Autenticar credenciales.
* `GET /api/usuarios/{id}` — Obtener datos de usuario.

### Reservas (`/api/reservas`)
* `GET /api/reservas` — Listar reservas.
* `POST /api/reservas` — Crear nueva reserva (`PENDIENTE`).
* `PATCH /api/reservas/{id}/estado?valor=APROBADA` — Cambiar estado de reserva.

### Finanzas (`/api/movimientos`)
* `GET /api/movimientos` — Listar ingresos y gastos.
* `GET /api/movimientos/resumen` — Obtener balance total (ingresos, gastos, saldo).
* `POST /api/movimientos` — Registrar nuevo movimiento financiero.
