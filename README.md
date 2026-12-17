# Junta de Vecinos Zaror — Backend

3 microservicios Spring Boot (usuarios, reservas y finanzas). La app Android (frontend) se entrega por separado.

### Usuarios de prueba
El `usuarios-service` crea estas cuentas automáticamente la primera vez que arranca, con IDs fijos 1, 2 y 3 (clave de todas: `Junta1234`):

| Perfil | Correo |
|---|---|
| Vecino | `vecino@junta.cl` |
| Secretaría | `secretaria@junta.cl` |
| Tesorería | `tesoreria@junta.cl` |

También se pueden crear cuentas nuevas desde *Crear cuenta*, que siempre tienen perfil Vecino. Secretaría y Tesorería existen solo como cuentas de prueba.

## 4. Endpoints utilizados

### Microservicio `usuarios-service` — `http://10.0.2.2:8083`
| Método | Ruta | Descripción |
|---|---|---|
| POST | `/api/usuarios/registro` | Crea un usuario con perfil Vecino (409 si el correo ya existe) |
| POST | `/api/usuarios/login` | Valida correo y clave; devuelve el usuario (401 si no calzan) |
| GET | `/api/usuarios` · `/api/usuarios/{id}` | Lista / obtiene (nunca incluye la clave) |
| PUT | `/api/usuarios/{id}` | Actualiza el nombre |
| DELETE | `/api/usuarios/{id}` | Elimina (204) |

### Microservicio `reservas-service` — `http://10.0.2.2:8081`
| Método | Ruta | Descripción |
|---|---|---|
| GET | `/api/reservas` | Lista todas (opcional `?usuarioId=`) |
| GET | `/api/reservas/{id}` | Obtiene una |
| GET | `/api/reservas/ocupada?fecha=dd/MM/yyyy` | `{"ocupada": true/false}` |
| POST | `/api/reservas` | Crea (queda `PENDIENTE`) |
| PUT | `/api/reservas/{id}` | Actualiza datos |
| PATCH | `/api/reservas/{id}/estado?valor=APROBADA` | Cambia estado (409 si la fecha ya está aprobada) |
| DELETE | `/api/reservas/{id}` | Elimina (204) |

### Microservicio `finanzas-service` — `http://10.0.2.2:8082`
| Método | Ruta | Descripción |
|---|---|---|
| GET | `/api/movimientos` | Lista movimientos |
| GET | `/api/movimientos/resumen` | `{ingresos, gastos, saldo}` |
| GET | `/api/movimientos/{id}` | Obtiene uno |
| POST | `/api/movimientos` | Crea (`tipo`: INGRESO / GASTO) |
| PUT | `/api/movimientos/{id}` | Actualiza |
| DELETE | `/api/movimientos/{id}` | Elimina (204) |

## Pasos para ejecutar

**Requisitos:** JDK 17 y Maven 3.9+ (o Docker Desktop).

### Opción A: Levantar backend con Docker Compose (Recomendado)
```bash
docker compose up --build -d
```
Para detener los servicios: `docker compose down`

### Opción B: Levantar backend manualmente con Maven
Cada uno en su terminal:
```bash
cd usuarios-service && mvn spring-boot:run     # http://localhost:8083
cd reservas-service && mvn spring-boot:run     # http://localhost:8081
cd finanzas-service && mvn spring-boot:run     # http://localhost:8082
```
Consola de la BD (H2): `http://localhost:8081/h2-console`, `:8082/h2-console` y `:8083/h2-console`  
JDBC URL: `jdbc:h2:file:./data/reservasdb` (o `finanzasdb` / `usuariosdb`) · usuario `sa` · sin clave.

## Estructura del repositorio
```
├── usuarios-service/     # Spring Boot :8083
├── reservas-service/     # Spring Boot :8081
├── finanzas-service/     # Spring Boot :8082
├── docker-compose.yml
└── start_all_backend.bat
```
