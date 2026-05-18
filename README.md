# bd_transaction_kaggle

Base de datos PostgreSQL del proyecto. Sigue los pasos según tu sistema operativo.

---

## Requisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) instalado y corriendo
- [DBeaver Community](https://dbeaver.io/download/) como cliente de base de datos
- El archivo `bd_python.dump` en la misma carpeta que `compose.yml`

---

## 1. Levantar el contenedor

Abre una terminal en la carpeta del proyecto y ejecuta:

```bash
docker compose up -d
```

Verifica que el contenedor esté corriendo:

```bash
docker ps
```

Deberías ver `postgres_banco` en la lista.

---

## 2. Restaurar la base de datos

El dump usa formato custom de PostgreSQL. Primero copia el archivo al contenedor y luego restáuralo.

### macOS / Linux

```bash
docker cp bd_python.dump postgres_banco:/tmp/bd_python.dump
docker exec -it postgres_banco pg_restore -U root -d bd_banco /tmp/bd_python.dump
```

### Windows (PowerShell o CMD)

```powershell
docker cp bd_python.dump postgres_banco:/tmp/bd_python.dump
docker exec -it postgres_banco pg_restore -U root -d bd_banco /tmp/bd_python.dump
```

> El proceso puede tardar unos minutos por el tamaño del dump. Si aparecen advertencias menores (`WARNING`) al restaurar, son normales y se pueden ignorar.

---

## 3. Verificar la restauración

Confirma que las tablas se cargaron correctamente:

```bash
docker exec -it postgres_banco psql -U root -d bd_banco -c "\dt"
```

Deberías ver una lista de tablas. Para revisar cuántos registros hay en alguna tabla específica:

```bash
docker exec -it postgres_banco psql -U root -d bd_banco -c "SELECT COUNT(*) FROM <nombre_tabla>;"
```

O para ver todas las tablas del schema público con una query:

```bash
docker exec -it postgres_banco psql -U root -d bd_banco -c "SELECT tablename FROM pg_tables WHERE schemaname = 'public';"
```

---

## 4. Conectar con DBeaver

Abre DBeaver y crea una nueva conexión con los siguientes datos:

| Campo      | Valor       |
|------------|-------------|
| Type       | PostgreSQL  |
| Host       | `localhost` |
| Port       | `5432`      |
| Database   | `bd_banco`  |
| Username   | `root`      |
| Password   | `root`      |

**Pasos:**
1. Clic en **New Database Connection** (ícono de enchufe con `+`)
2. Selecciona **PostgreSQL**
3. Llena los campos de la tabla de arriba
4. Clic en **Test Connection** — si pide descargar el driver, acepta
5. Clic en **Finish**

---

## 5. Detener el contenedor

Cuando termines de trabajar:

```bash
docker compose down
```

Los datos persisten en la carpeta `pg_data/` del proyecto, por lo que no necesitas restaurar el dump la próxima vez, solo volver a hacer `docker compose up -d`.

---

## Credenciales

| Campo    | Valor      |
|----------|------------|
| Usuario  | `root`     |
| Password | `root`     |
| DB       | `bd_banco` |
| Puerto   | `5432`     |
