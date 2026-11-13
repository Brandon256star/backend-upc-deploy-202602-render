# 📦 Sistema de Almacén – Backend (Grupo 03)

Backend del sistema de almacén desarrollado como proyecto académico con una arquitectura cliente-servidor.

* **Backend:** Java + Spring Boot (entregado terminado por el docente)
* **Frontend:** Angular (lo desarrolla cada alumno)
* **Base de datos:** MySQL
* **Pruebas de API:** Postman

## 📋 Descripción

El docente entrega el backend terminado (API REST). Cada alumno desarrolla en **Angular** el módulo de **una tabla** (listar, registrar, editar y eliminar), consumiendo los endpoints de este documento y cargando los combos (selectores) de los campos foráneos con los endpoints de `/api/util`.

Los endpoints de estas tablas **no usan token**: no hace falta hacer login ni enviar el header `Authorization`.

## 🛠️ Tecnologías utilizadas

### Backend

* Java 25
* Spring Boot 4.1.1
* Spring Data JPA
* Spring Security (los endpoints de este documento están abiertos con `permitAll`)
* Maven (incluye `mvnw`)
* MySQL

### Frontend (a cargo de los alumnos)

* Angular
* TypeScript
* HTML5 y CSS3

### Herramientas

* Postman
* Git

## ▶️ Ejecución del backend

1. Crear la base de datos ejecutando el script `SQL_Grupo03_Sistema_Almacen.sql` en MySQL. Crea la base `grupo03_sistema_almacen` con datos de ejemplo.
2. Revisar `src/main/resources/application.properties` y ajustar el usuario y la contraseña de MySQL a tu máquina (por defecto `root` / `mysql`).
3. Levantar el backend:

```bash
./mvnw spring-boot:run
```

En Windows: `mvnw.cmd spring-boot:run`.

El servidor estará disponible en:

```
http://localhost:8091
```

El backend acepta peticiones del frontend solo desde `http://localhost:4200` (CORS). Levanta Angular con `ng serve` en ese puerto.

## 👥 Asignación de tablas

| N° | Código | Alumno | Tabla asignada | Ruta base |
| -- | ------ | ------ | -------------- | --------- |
| 1 | N04194725 | Bejar Huamanttupa Jhon | `Almacen` | `/url/almacen` |
| 2 | N04018938 | Tello Flores Yvan Jesus | `Producto` | `/url/producto` |
| 3 | N04442322 | Salvador Huamani Eduardo Fabian | `Proveedor` | `/url/proveedor` |
| 4 | N04371373 | Castillo Sotelo Fernando Alonso | `OrdenCompra` | `/url/ordenCompra` |
| 5 | N01487438 | Mejia Zarate Brandon Ernesto | `StockAlmacen` | `/url/stockAlmacen` |

Cada alumno trabaja **solo su tabla**, pero puede ver el resto de secciones para entender cómo se relacionan.

## 📌 Reglas generales para consumir la API

**URL base:** `http://localhost:8091`

> ⚠️ Las rutas de las tablas empiezan con **`/url/`** (no `/api/`). Los combos sí usan `/api/util`.

### Operaciones de cada tabla

Las cinco tablas tienen exactamente los mismos endpoints. Reemplaza `{ruta}` por la ruta base de tu tabla (por ejemplo `almacen`).

| Operación | Método | Endpoint | Cuerpo | Respuesta |
| --------- | ------ | -------- | ------ | --------- |
| Listar | `GET` | `/url/{ruta}` | — | `200` y lista de registros |
| Obtener por id | `GET` | `/url/{ruta}/{id}` | — | `200` y el registro, o `404` si no existe |
| **Registrar** | `POST` | `/url/{ruta}` | JSON **sin** el id | `200` y el registro creado (con su id) |
| Actualizar | `PUT` | `/url/{ruta}` | JSON **con** el id | `200` y el registro actualizado |
| Eliminar | `DELETE` | `/url/{ruta}/{id}` | — | `200` sin contenido |

### Cómo enviar los campos foráneos

Los campos foráneos se envían como **objeto con solo su id**, no como número suelto:

```json
"almacen": { "idAlmacen": 1 },
"tipoAlmacen": { "idDataCatalogo": 13 }
```

* Si la clave foránea apunta a un **catálogo** (ubicación, tipo, categoría, estado, etc.), el id se llama `idDataCatalogo`.
* Si apunta a otra tabla, el id lleva el nombre de esa tabla: `idAlmacen`, `idProveedor`, `idProducto`.

### Formatos de datos

| Tipo | Formato | Ejemplo |
| ---- | ------- | ------- |
| Fecha y hora | `yyyy-MM-dd'T'HH:mm:ss` | `"2026-12-01T10:00:00"` |
| Decimal | número JSON con punto | `1200.50` |
| Entero | número JSON | `20` |
| Estado | texto; `"1"` = activo | `"1"` |

### Puntos importantes

* En el **PUT** el id debe ir dentro del JSON (no en la URL). Si lo omites, el backend crea un registro nuevo en lugar de actualizar.
* En el **POST** no envíes el id: lo genera la base de datos.
* Siempre envía el header `Content-Type: application/json` en `POST` y `PUT`.
* Si un campo obligatorio de la base de datos (`NOT NULL`) llega vacío, el backend responde con error `500`.
* Los valores por defecto de la base de datos **no se aplican** si omites el campo: envía siempre `estado` y los demás campos que quieras guardar (`precioUnitario`, `stockActual`, `fechaOrden`, `montoTotal`, `stockMinimo`).

## 🔗 Endpoints para cargar los combos (campos foráneos)

Todos son `GET`, no necesitan token y se cargan **al abrir el formulario**.

| Endpoint | Qué devuelve | Valor del combo | Texto a mostrar |
| -------- | ------------ | --------------- | --------------- |
| `/api/util/listaAlmacenes` | Almacenes | `idAlmacen` | `nombre` |
| `/api/util/listaProveedores` | Proveedores | `idProveedor` | `razonSocial` |
| `/api/util/listaProductos` | Productos | `idProducto` | `codigo` y `nombre` |
| `/api/util/listaCategoriaDeProducto` | Catálogo: categoría de producto | `idDataCatalogo` | `descripcion` |
| `/api/util/listaUnidadDeMedida` | Catálogo: unidad de medida | `idDataCatalogo` | `descripcion` |
| `/api/util/listaEstadoDeOrden` | Catálogo: estado de orden | `idDataCatalogo` | `descripcion` |
| `/api/util/listaUbicacionDeAlmacen` | Catálogo: ubicación de almacén | `idDataCatalogo` | `descripcion` |
| `/api/util/listaTipoDeAlmacen` | Catálogo: tipo de almacén | `idDataCatalogo` | `descripcion` |
| `/api/util/listaTipoDeProveedor` | Catálogo: tipo de proveedor | `idDataCatalogo` | `descripcion` |
| `/api/util/listaCondicionDePago` | Catálogo: condición de pago | `idDataCatalogo` | `descripcion` |

> `/api/util/listaTipoDeMovimiento` también existe, pero pertenece a otra tabla (`MovimientoInventario`) y **no lo usa ninguno de los cinco registros**.

Ejemplo de respuesta de un combo de catálogo (`/api/util/listaTipoDeAlmacen`):

```json
[
  { "idDataCatalogo": 13, "descripcion": "Central", "estado": "1", "catalogo": { "idCatalogo": 6, "descripcion": "Tipo Almacén", "estado": "1" } },
  { "idDataCatalogo": 14, "descripcion": "Regional", "estado": "1", "catalogo": { "idCatalogo": 6, "descripcion": "Tipo Almacén", "estado": "1" } }
]
```

Ejemplo de respuesta de un combo de otra tabla (`/api/util/listaAlmacenes`): devuelve cada almacén completo.

```json
[
  { "idAlmacen": 1, "nombre": "Almacén Central - Lima", "ubicacion": "Av. Central 123 - Ate", "capacidadM3": 1500.00, "estado": "1", "ubicacionAlmacen": { "idDataCatalogo": 10, "descripcion": "Lima" }, "tipoAlmacen": { "idDataCatalogo": 13, "descripcion": "Central" } }
]
```

### Ejemplo en Angular

```typescript
// util.service.ts
import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';

@Injectable({ providedIn: 'root' })
export class UtilService {
  private api = 'http://localhost:8091/api/util';
  constructor(private http: HttpClient) {}

  listaTipoDeAlmacen()      { return this.http.get<any[]>(`${this.api}/listaTipoDeAlmacen`); }
  listaUbicacionDeAlmacen() { return this.http.get<any[]>(`${this.api}/listaUbicacionDeAlmacen`); }
}
```

```html
<!-- el valor del combo es el objeto con su id -->
<select [(ngModel)]="almacen.tipoAlmacen" name="tipoAlmacen">
  <option *ngFor="let t of tipos" [ngValue]="{ idDataCatalogo: t.idDataCatalogo }">{{ t.descripcion }}</option>
</select>
```

---

## 1️⃣ Alumno 1 – `Almacen`

**Alumno:** Bejar Huamanttupa Jhon (N04194725)
**Ruta base:** `/url/almacen`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idAlmacen` | número | — | Lo genera la base de datos |
| `ubicacionAlmacen` | objeto | ✅ | Clave foránea a catálogo (Lima, Callao, Lurín) |
| `tipoAlmacen` | objeto | ✅ | Clave foránea a catálogo (Central, Regional, Repuestos) |
| `nombre` | texto | ✅ | Hasta 100 caracteres |
| `ubicacion` | texto | No | Dirección, texto libre |
| `capacidadM3` | decimal | No | Máximo `99999999.99` |
| `estado` | texto | No | `"1"` = activo |

> ⚠️ `ubicacionAlmacen` es el **combo** (objeto); `ubicacion` es solo la dirección en texto.

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `ubicacionAlmacen` | `GET /api/util/listaUbicacionDeAlmacen` | `idDataCatalogo` | `descripcion` |
| `tipoAlmacen` | `GET /api/util/listaTipoDeAlmacen` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/almacen`

```json
{
  "ubicacionAlmacen": { "idDataCatalogo": 10 },
  "tipoAlmacen": { "idDataCatalogo": 13 },
  "nombre": "Almacén Miraflores",
  "ubicacion": "Av. Larco 500 - Miraflores",
  "capacidadM3": 1200.50,
  "estado": "1"
}
```

### Actualizar – `PUT /url/almacen`

Mismo JSON, agregando `"idAlmacen": 1` como primer campo.

---

## 2️⃣ Alumno 2 – `Producto`

**Alumno:** Tello Flores Yvan Jesus (N04018938)
**Ruta base:** `/url/producto`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idProducto` | número | — | Lo genera la base de datos |
| `categoria` | objeto | ✅ | Clave foránea a catálogo |
| `unidadMedida` | objeto | ✅ | Clave foránea a catálogo |
| `codigo` | texto | ✅ | Hasta 30 caracteres, por ejemplo `"PROD-006"` |
| `nombre` | texto | ✅ | Hasta 100 caracteres |
| `precioUnitario` | decimal | No | Máximo `99999999.99` |
| `stockActual` | número | No | Entero |
| `estado` | texto | No | `"1"` = activo |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `categoria` | `GET /api/util/listaCategoriaDeProducto` | `idDataCatalogo` | `descripcion` |
| `unidadMedida` | `GET /api/util/listaUnidadDeMedida` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/producto`

```json
{
  "categoria": { "idDataCatalogo": 1 },
  "unidadMedida": { "idDataCatalogo": 6 },
  "codigo": "PROD-006",
  "nombre": "Mouse Inalámbrico",
  "precioUnitario": 85.00,
  "stockActual": 30,
  "estado": "1"
}
```

### Actualizar – `PUT /url/producto`

Mismo JSON, agregando `"idProducto": 1` como primer campo.

---

## 3️⃣ Alumno 3 – `Proveedor`

**Alumno:** Salvador Huamani Eduardo Fabian (N04442322)
**Ruta base:** `/url/proveedor`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idProveedor` | número | — | Lo genera la base de datos |
| `tipoProveedor` | objeto | ✅ | Clave foránea a catálogo |
| `condicionPago` | objeto | ✅ | Clave foránea a catálogo |
| `ruc` | texto | ✅ | Hasta 11 caracteres (el RUC tiene 11 dígitos) |
| `razonSocial` | texto | ✅ | Hasta 150 caracteres |
| `telefono` | texto | No | Hasta 20 caracteres |
| `estado` | texto | No | `"1"` = activo |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `tipoProveedor` | `GET /api/util/listaTipoDeProveedor` | `idDataCatalogo` | `descripcion` |
| `condicionPago` | `GET /api/util/listaCondicionDePago` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/proveedor`

```json
{
  "tipoProveedor": { "idDataCatalogo": 16 },
  "condicionPago": { "idDataCatalogo": 19 },
  "ruc": "20600066666",
  "razonSocial": "Suministros del Sur SAC",
  "telefono": "014567890",
  "estado": "1"
}
```

### Actualizar – `PUT /url/proveedor`

Mismo JSON, agregando `"idProveedor": 1` como primer campo.

---

## 4️⃣ Alumno 4 – `OrdenCompra`

**Alumno:** Castillo Sotelo Fernando Alonso (N04371373)
**Ruta base:** `/url/ordenCompra`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idOrdenCompra` | número | — | Lo genera la base de datos |
| `almacen` | objeto | ✅ | Clave foránea a almacén |
| `proveedor` | objeto | ✅ | Clave foránea a proveedor |
| `estadoOrden` | objeto | ✅ | Clave foránea a catálogo (Completado, Pendiente) |
| `fechaOrden` | fecha y hora | No | `yyyy-MM-dd'T'HH:mm:ss`. Si no la envías queda vacía |
| `montoTotal` | decimal | No | Máximo `99999999.99` |
| `observacion` | texto | No | Texto libre |
| `estado` | texto | No | `"1"` = activo |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `almacen` | `GET /api/util/listaAlmacenes` | `idAlmacen` | `nombre` |
| `proveedor` | `GET /api/util/listaProveedores` | `idProveedor` | `razonSocial` |
| `estadoOrden` | `GET /api/util/listaEstadoDeOrden` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/ordenCompra`

```json
{
  "almacen": { "idAlmacen": 1 },
  "proveedor": { "idProveedor": 1 },
  "estadoOrden": { "idDataCatalogo": 9 },
  "fechaOrden": "2026-12-01T10:00:00",
  "montoTotal": 5000.00,
  "observacion": "Compra de materiales de oficina",
  "estado": "1"
}
```

### Actualizar – `PUT /url/ordenCompra`

Mismo JSON, agregando `"idOrdenCompra": 1` como primer campo.

---

## 5️⃣ Alumno 5 – `StockAlmacen`

**Alumno:** Mejia Zarate Brandon Ernesto (N01487438)
**Ruta base:** `/url/stockAlmacen`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idStock` | número | — | Lo genera la base de datos |
| `almacen` | objeto | ✅ | Clave foránea a almacén |
| `producto` | objeto | ✅ | Clave foránea a producto |
| `cantidad` | número | ✅ | Entero |
| `stockMinimo` | número | No | Entero |
| `estado` | texto | No | `"1"` = activo |

> ⚠️ La pareja **`almacen` + `producto` es única**: no puede haber dos registros de stock del mismo producto en el mismo almacén. Si registras una pareja que ya existe, el backend responde con error `500`. Para editar el stock de una pareja existente usa el `PUT`.

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `almacen` | `GET /api/util/listaAlmacenes` | `idAlmacen` | `nombre` |
| `producto` | `GET /api/util/listaProductos` | `idProducto` | `codigo` y `nombre` |

### Registrar – `POST /url/stockAlmacen`

```json
{
  "almacen": { "idAlmacen": 4 },
  "producto": { "idProducto": 1 },
  "cantidad": 20,
  "stockMinimo": 5,
  "estado": "1"
}
```

### Actualizar – `PUT /url/stockAlmacen`

Mismo JSON, agregando `"idStock": 1` como primer campo.

---

## 🧪 Pruebas con Postman

El proyecto incluye la colección **`Grupo03_Sistema_Almacen.postman_collection.json`**.

1. En Postman: **Import** y selecciona el archivo.
2. La colección ya trae la variable `baseUrl` con el valor `http://localhost:8091`. Cámbiala si tu backend usa otro puerto.
3. Con el backend levantado, abre la carpeta de **tu alumno**. Cada carpeta contiene, en este orden:
   * **Combos:** los `GET` de `/api/util` que llenan tus selectores. Guardan automáticamente el primer id de cada lista para usarlo en el registro.
   * **1. Registrar** (`POST`): crea un registro con esos ids y guarda el id creado.
4. Para correr toda una carpeta de una vez: clic derecho sobre ella, **Run folder**.

Cada petición incluye pruebas automáticas (pestaña **Tests**) que verifican el código de respuesta esperado (`200`) y que la lista de cada combo no esté vacía.

En la carpeta de `StockAlmacen`, el registro busca solo una pareja almacén + producto que todavía no exista, por lo que se puede ejecutar varias veces.

> Cada vez que ejecutas **Registrar** se crea un registro nuevo en la base. Para repetir la prueba sin acumular datos, bórralo con `DELETE /url/{ruta}/{id}` o vuelve a ejecutar el script SQL.

### 📎 IDs de referencia (datos de ejemplo del script)

| Dato | Ids |
| ---- | --- |
| Almacenes / Proveedores / Productos | `1` a `5` en cada tabla |
| Categoría de producto | `1` Electrónica, `2` Oficina |
| Unidad de medida | `6` Unidad, `7` Caja |
| Estado de orden | `8` Completado, `9` Pendiente |
| Ubicación de almacén | `10` Lima, `11` Callao, `12` Lurín |
| Tipo de almacén | `13` Central, `14` Regional, `15` Repuestos |
| Tipo de proveedor | `16` Distribuidor, `17` Importador, `18` Fabricante |
| Condición de pago | `19` Contado, `20` Crédito 30 días |
| Stock ya registrado (almacén-producto) | 1-1, 2-1, 1-2, 3-2, 2-3, 3-3, 1-4, 5-5 |

Estos ids sirven para probar rápido, pero en Angular **siempre carga los combos desde `/api/util`**; no escribas ids fijos en el código.

## ❗ Errores comunes

| Síntoma | Causa probable |
| ------- | -------------- |
| `401` | Estás llamando a una ruta que no es de este documento, o con la ruta mal escrita (recuerda `/url/` para las tablas y `/api/util` para los combos). |
| Error de CORS en el navegador | Angular no está corriendo en `http://localhost:4200`. |
| `500` al registrar | Falta un campo obligatorio, o enviaste un campo foráneo como número suelto en vez de objeto `{ "idXxx": n }`. |
| `500` al registrar `StockAlmacen` | Esa pareja almacén + producto ya existe. |
| El PUT crea un registro nuevo | Falta el id dentro del JSON. |
| En `Almacen` la ubicación no se guarda | El combo va en `ubicacionAlmacen` (objeto); `ubicacion` es solo texto. |
| `fechaOrden` queda vacía | No la enviaste, o el formato no es `yyyy-MM-dd'T'HH:mm:ss`. |
| `404` al obtener por id | El registro no existe. |

## 📄 Licencia

Proyecto desarrollado con fines académicos.
