# Aplicación web de Rutas Turísticas

**Evaluación 5 – Técnicas de Programación y Laboratorio**  
**Universidad de Antioquia**

## Presentación

Desarrollé este proyecto como parte de la Evaluación 5 de la asignatura Técnicas de Programación y Laboratorio. Mi propósito es construir una aplicación web que permita administrar rutas turísticas de diferentes ciudades y consultar las paradas que componen cada recorrido.

Con este trabajo puse en práctica el desarrollo de una aplicación fullstack, la creación de una API REST, la persistencia de información mediante JPA y la comunicación entre el servidor y una interfaz web.

## Tecnologías utilizadas

- **Java 21** como versión de compilación configurada en el proyecto.
- **Spring Boot 4.0.6** para la aplicación backend.
- **Spring Data JPA / Hibernate** para el mapeo objeto-relacional y el acceso a los datos.
- **PostgreSQL** como sistema gestor de base de datos.
- **HTML** para la estructura de la interfaz.
- **Bootstrap 5.3.3** para los estilos y componentes visuales.
- **AngularJS 1.8.3** para la lógica de la aplicación cliente.
- **Springdoc OpenAPI / Swagger** para consultar y probar la API REST.
- **Maven** para administrar dependencias, compilar y ejecutar el proyecto.

## Modelo relacional

La base de datos `rutasturisticas` está organizada en cinco tablas:

| Tabla | Descripción |
|---|---|
| `tipo` | Almacena los tipos de rutas turísticas. |
| `pais` | Almacena los países. |
| `ciudad` | Almacena las ciudades y su país correspondiente. |
| `ruta` | Almacena las rutas asociadas a una ciudad y a un tipo. |
| `parada` | Almacena las paradas de cada ruta, incluido su orden. |

Las relaciones principales son: un país puede tener varias ciudades; una ciudad puede tener varias rutas; cada ruta pertenece a un tipo y puede tener varias paradas.

## Funcionalidades implementadas

### API REST

Implementé operaciones **GET, POST, PUT y DELETE** para administrar las entidades `Tipo`, `Pais`, `Ciudad`, `Ruta` y `Parada`.

También incluí consultas específicas para:

- Obtener las rutas asociadas a una ciudad.
- Obtener las paradas asociadas a una ruta, ordenadas por el campo `orden`.

### Aplicación web

Desde la interfaz puedo:

1. Consultar la lista de ciudades y seleccionar una.
2. Consultar las rutas de la ciudad seleccionada.
3. Agregar, modificar y eliminar rutas.
4. Seleccionar una ruta y consultar sus paradas ordenadas.
5. Agregar, modificar y eliminar paradas.

## Datos de demostración

Incluí datos de demostración de **14 países, 31 ciudades, 8 tipos de ruta, 27 rutas y 107 paradas**. Los destinos incluyen ciudades de Colombia, Brasil, Chile, México, Estados Unidos y Europa, además de otros destinos internacionales.

Entre los recorridos incluidos está **Centro Histórico y Arte Urbano**, de Medellín, con paradas como Parque Berrío, Plaza Botero, Museo de Antioquia y Palacio de la Cultura. También conservé el recorrido de París que aparece como referencia en el enunciado.

Las coordenadas geográficas son aproximadas y se utilizan como datos de referencia para los puntos de cada recorrido. Los recorridos son datos de demostración; no representan itinerarios oficiales.

## Estructura del proyecto

```text
RutasTuristicasUdeAGr1/
├── .mvn/
├── mvnw
├── mvnw.cmd
├── pom.xml
├── sql/
│   ├── 00_Crear_Base_Datos-OPCIONAL.sql
│   ├── 01_DDL_Rutas_Turisticas.sql
│   └── 02_DML_Datos_Demostracion.sql
└── src/
    ├── main/
    │   ├── java/rutasturisticas/api/
    │   │   ├── aplicacion/servicios/
    │   │   ├── dominio/entidades/
    │   │   ├── infraestructura/repositorios/
    │   │   └── presentacion/
    │   │       ├── config/
    │   │       └── controladores/
    │   └── resources/
    │       ├── application.properties
    │       └── static/
    │           ├── css/
    │           ├── js/
    │           └── index.html
    └── test/
```

## Requisitos para ejecutar el proyecto

- PostgreSQL instalado y en ejecución.
- JDK compatible con la versión de Java configurada en `pom.xml` (Java 21).
- Maven instalado, o utilizar el Maven Wrapper incluido en el repositorio.

## Preparación de la base de datos

Los archivos SQL se encuentran en la carpeta `sql/`. Deben ejecutarse en este orden:

### 1. Crear la base de datos (opcional)

El archivo `00_Crear_Base_Datos-OPCIONAL.sql` crea la base de datos `rutasturisticas`.

- En pgAdmin, abrir Query Tool conectado a la base de datos `postgres`.
- Abrir y ejecutar `00_Crear_Base_Datos-OPCIONAL.sql` por separado.
- Actualizar la lista de bases de datos y conectarse a `rutasturisticas`.

Este paso es opcional cuando la base de datos ya existe. La instrucción `CREATE DATABASE` debe ejecutarse fuera de un bloque transaccional.

### 2. Crear las tablas

Con Query Tool conectado a `rutasturisticas`, abrir y ejecutar:

```text
sql/01_DDL_Rutas_Turisticas.sql
```

Este archivo crea las cinco tablas, sus secuencias, llaves primarias, llaves foráneas e índices. No elimina las tablas ni los datos existentes.

### 3. Cargar los datos de demostración

Conectado a `rutasturisticas`, abrir y ejecutar:

```text
sql/02_DML_Datos_Demostracion.sql
```

Al finalizar, el archivo presenta una consulta con el conteo de registros de las cinco tablas. Utiliza `ON CONFLICT DO NOTHING` para evitar duplicar registros que ya existan.

## Configuración de conexión

La conexión de Spring Boot se configura en:

```text
src/main/resources/application.properties
```

La configuración debe apuntar a la base de datos local `rutasturisticas`, en el puerto `5432`. El usuario y la contraseña deben corresponder a la instalación local de PostgreSQL. Si los datos de conexión del equipo son diferentes, se deben ajustar en ese archivo antes de ejecutar la aplicación.

## Ejecutar la aplicación

Abrir una terminal en la carpeta raíz del proyecto, donde se encuentra `pom.xml`, y ejecutar:

### Compilar y ejecutar las pruebas

```bash
mvn clean package
```

### Iniciar Spring Boot

```bash
mvn spring-boot:run
```

Cuando el servidor inicie correctamente, la aplicación queda disponible en el puerto `8080`.

## Direcciones de prueba

- **Aplicación web:** http://localhost:8080/
- **Swagger UI:** http://localhost:8080/swagger-ui/index.html
- **Documentación OpenAPI:** http://localhost:8080/v3/api-docs

## Verificaciones realizadas

En mi equipo comprobé la creación y carga de la base de datos, la compilación del proyecto con Maven, la conexión de Spring Boot con PostgreSQL, la apertura de Swagger y el funcionamiento de la interfaz web.

También realicé pruebas de las operaciones de consulta, creación, modificación y eliminación de los registros, utilizando datos temporales y verificando posteriormente que los datos de demostración originales permanecieran en la base de datos.

## Comentario final

Este proyecto me permitió integrar los conceptos de bases de datos relacionales, programación backend y desarrollo web. Durante su implementación pude comprobar cómo se relacionan las entidades mediante JPA, cómo se exponen sus operaciones a través de una API REST y cómo una interfaz AngularJS consume esos servicios para administrar rutas y paradas turísticas.

---

**Repositorio:** [RutasTuristicasUdeAGr1](https://github.com/chris-udealabs9/RutasTuristicasUdeAGr1)
