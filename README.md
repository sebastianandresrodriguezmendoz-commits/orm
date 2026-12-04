# Sistema de Inventario - CRUD con Svelte 5 + API Flask ORM

**Programa:** Tecnólogo en Análisis y Desarrollo de Software (ADSO) - SENA  
**Actividad:** Consumo de una API Flask + SQLAlchemy desde un framework de JavaScript (Svelte 5 + Vite).

---

## 🛠️ Arquitectura del Proyecto

El sistema está organizado en una arquitectura de tres capas desacopladas:
1. **Frontend (Presentación):** Desarrollado en **Svelte 5** compilado con **Vite**. Consume la API mediante `fetch` con peticiones HTTP/JSON (GET, POST, PUT, DELETE).
2. **Backend (Lógica y Servicios):** Desarrollado en **Python con Flask**, Flask-CORS, Flasgger (Swagger/OpenAPI) y SQLAlchemy ORM.
3. **Base de Datos (Persistencia):** **MySQL** (`db_products`), con las tablas `categorias`, `productos` y `entradas`.

---

## 📁 Estructura del Repositorio

```text
├── backend/                  # API Flask con SQLAlchemy y Swagger
│   ├── app/
│   │   ├── common/           # Configuración de BD y manejador de errores
│   │   ├── controller/       # Rutas y Blueprints de la API
│   │   ├── models/           # Modelos ORM (Categoria, Producto, Entrada)
│   │   └── services/         # Lógica de negocio y validaciones
│   ├── Data/                 # Archivos de datos de prueba
│   ├── main.py               # Punto de entrada de la API Flask
│   └── requirements.txt      # Dependencias de Python
├── frontend-svelte/          # Frontend interactivo con Svelte 5 + Vite
│   ├── src/
│   │   ├── lib/              # Componente CrudPage.svelte (reactivo con runas $state)
│   │   ├── services/         # Núcleo común: config.js, api.js, validators.js, entidades.js
│   │   ├── App.svelte        # Navegación por pestañas (Productos / Categorías / Entradas)
│   │   ├── estilos.css       # Estilos visuales
│   │   └── main.js           # Montaje de la aplicación Svelte
│   └── vite.config.js        # Configuración del servidor Vite (puerto 5174)
├── database/
│   └── db_products.sql       # Script DDL de la base de datos
├── scripts/
│   └── cargar_datos.py       # Script para cargar datos iniciales vía API
└── docs/
    └── postman/              # Colección y entorno de pruebas en Postman
```

---

## 🚀 Guía de Ejecución en Modo Desarrollo

### 1. Base de Datos
Asegúrate de tener el servidor MySQL en ejecución y la base de datos creada:
```sql
CREATE DATABASE IF NOT EXISTS db_products CHARACTER SET utf8mb4;
```

### 2. Encender el Backend (Flask)
En una terminal:
```bash
cd backend
# Activar entorno virtual
.\venv\Scripts\Activate.ps1
# Iniciar servidor
python main.py
```
- **API Base:** [http://localhost:5000](http://localhost:5000)
- **Documentación Swagger:** [http://localhost:5000/apidocs/](http://localhost:5000/apidocs/)

### 3. Cargar Datos de Ejemplo (Opcional)
Con el backend encendido, en una segunda terminal ejecuta:
```bash
python scripts\cargar_datos.py
```

### 4. Encender el Frontend (Svelte 5 + Vite)
En otra terminal:
```bash
cd frontend-svelte
npm install    # (solo la primera vez)
npm run dev
```
Abre en tu navegador: [http://localhost:5174](http://localhost:5174)

---

## 🧪 Pruebas con Postman y Swagger
En la carpeta `docs/postman/` encontrarás:
- `Inventario_ORM.postman_collection.json`: Pruebas automatizadas de las operaciones CRUD (GET, POST, PUT, DELETE) con validaciones de código de estado (200, 201, 404, 422).
- `Inventario_local.postman_environment.json`: Entorno con variable `base_url = http://localhost:5000`.
