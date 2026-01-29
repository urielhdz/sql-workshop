# PostgreSQL Sample Database (Webshop)

Este proyecto ejecuta un contenedor PostgreSQL con los datos de ejemplo del [PostgreSQLSampleDatabase](https://github.com/JannikArndt/PostgreSQLSampleDatabase) (webshop: clientes, productos, pedidos). Los datos se guardan en un volumen de Docker para que persistan al reiniciar el contenedor.

## Requisitos previos

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Cómo ejecutar el contenedor

1. **Construir e iniciar el contenedor:**

   ```bash
   docker compose up -d --build
   ```

2. **Esperar la configuración inicial** (solo en la primera ejecución):
   - La imagen clona el repositorio de la base de datos de ejemplo y ejecuta `./restore.sh myDatabaseName`.
   - Esto ocurre de forma automática mediante scripts de init cuando el directorio de datos está vacío.
   - Espera 30–60 segundos y revisa los logs si quieres:

   ```bash
   docker compose logs -f postgres
   ```

3. **Detener el contenedor:**

   ```bash
   docker compose down
   ```

   Los datos se conservan en el volumen `postgres_data`. Para eliminarlos también:

   ```bash
   docker compose down -v
   ```

## Ejecutar consultas dentro del contenedor

Conectarte a la **base de datos de ejemplo** `myDatabaseName` y ejecutar SQL:

```bash
docker exec -it webshop psql -U postgres -d myDatabaseName -c "SELECT * FROM webshop.customer LIMIT 5;"
```

**Sesión interactiva de `psql`** (misma base de datos):

```bash
docker exec -it webshop psql -U postgres -d myDatabaseName
```

En el prompt `myDatabaseName=#` puedes escribir SQL, por ejemplo:

```sql
\dt webshop.*
SELECT * FROM webshop.product LIMIT 10;
\q
```

**Usar la base de datos por defecto `postgres`:**

```bash
docker exec -it webshop psql -U postgres -d postgres -c "SELECT 1;"
```

## Datos de conexión

| Parámetro | Valor              |
|----------|--------------------|
| Host     | `localhost`        |
| Puerto   | `5432`             |
| Usuario  | `postgres`         |
| Contraseña | `mysecretpassword` |
| BD de ejemplo | `myDatabaseName` |

## Volúmenes y persistencia

Por defecto, los datos de PostgreSQL se almacenan en el volumen con nombre `postgres_data`, montado en `/var/lib/postgresql/data` dentro del contenedor. Ese volumen persiste al hacer `docker compose down` y se reutiliza en el siguiente `docker compose up -d`.

### Cómo usar una carpeta del host como volumen

Si quieres que los datos se guarden en una **carpeta concreta de tu máquina** (por ejemplo para backups, inspección o compartir entre proyectos), sustituye el volumen con nombre por un **bind mount** en `docker-compose.yml`.

En la sección `volumes` del servicio `postgres`, cambia:

```yaml
volumes:
  - postgres_data:/var/lib/postgresql/data
```

por algo como:

```yaml
volumes:
  - RUTA_EN_TU_SISTEMA:/var/lib/postgresql/data
```

y **elimina** la sección `volumes:` del final del archivo (la que define `postgres_data`). Usa la ruta según tu sistema:

#### Linux

Ruta absoluta a la carpeta donde quieras los datos:

```yaml
volumes:
  - /home/tu-usuario/datos-postgres-webshop:/var/lib/postgresql/data
```

Ejemplo con ruta relativa al proyecto:

```yaml
volumes:
  - ./pgdata:/var/lib/postgresql/data
```

#### macOS

Ruta absoluta en tu usuario:

```yaml
volumes:
  - /Users/tu-usuario/datos-postgres-webshop:/var/lib/postgresql/data
```

O ruta relativa al directorio del proyecto:

```yaml
volumes:
  - ./pgdata:/var/lib/postgresql/data
```

#### Windows (Docker Desktop)

Usa rutas con barras normales `/`. Docker Desktop traduce las rutas de Windows.

Ruta en tu usuario (PowerShell o CMD):

```yaml
volumes:
  - C:/Users/tu-usuario/datos-postgres-webshop:/var/lib/postgresql/data
```

O carpeta en el directorio del proyecto (por ejemplo `.\pgdata`):

```yaml
volumes:
  - ./pgdata:/var/lib/postgresql/data
```

En **WSL 2**, usa rutas de Linux, por ejemplo:

```yaml
volumes:
  - /home/tu-usuario/datos-postgres-webshop:/var/lib/postgresql/data
```

#### Resumen

- **Linux / macOS:** rutas como `/home/...` o `/Users/...`; también `./pgdata` respecto al proyecto.
- **Windows:** `C:/Users/...` o `./pgdata`; en WSL, rutas Linux.
- La carpeta del host debe existir antes de `docker compose up`, o Docker la creará si tiene permisos.
- La primera vez que uses una carpeta nueva, PostgreSQL hará la init y el restore del sample otra vez (igual que con el volumen por defecto).
