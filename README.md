# 🧩 Mulesoft Archetype

**`mulesoft-archetype`** es un arquetipo base para la construcción de aplicaciones MuleSoft siguiendo buenas prácticas de desarrollo y el enfoque **API-led Connectivity**. Este arquetipo está diseñado para servir como plantilla reutilizable para la creación de **APIs System, Process o Experience**, con una estructura modular y mantenible.

Su propósito es garantizar:
- Consistencia
- Reutilización 
- Buenas prácticas.

## 🚀 Uso del Arquetipo

### Requisitos

- **Mule Runtime:** 4.6.x o superior  
- **Anypoint Studio:** 7.19 o superior  
- **Maven:** 3.6.x o superior  
- **Java:** 8 u 11


### Instalación

Clonar el arquetipo y usarlo como base para nuevas APIs:

```bash
git clone <URL>
```

### Importar en Anypoint Studio:

File → Import → Anypoint Studio Project from File System

Selecciona la carpeta del proyecto clonado

### Estructura de Carpetas

```text
my-mule-app/
├── src/
│   ├── main/
│   │   ├── mule/
│   │   │   ├── orchestrators/
│   │   │   │   ├── get-flights.xml
│   │   │   │   ├── health-check.xml
│   │   │   │   └── party-identity.xml
│   │   │   ├── clients/
│   │   │   │   ├── api-mulesoft.xml
│   │   │   │   ├── api-party-identity.xml
│   │   │   │   ├── api-swapi.xml
│   │   │   │   ├── ws-countries.xml
│   │   │   │   └── db-american-flights.xml
│   │   │   ├── commons/
│   │   │   │   ├── global-config.xml
│   │   │   │   ├── global-error-handler.xml
│   │   │   │   ├── flows-calls-error-handler.xml
│   │   │   │   └── utility-functions.xml
│   │   │   ├── handlers/
│   │   │   │   └── get-flights-handler.xml
│   │   ├── resources/
│   │   │   ├── properties/
│   │   │   │   ├── dev.properties
│   │   │   │   └── prod.properties
│   │   │   ├── schemas/
│   │   │   │   └── customer-schema.json
│   │   │   └── dwl/
│   │   │       └── transform-order.dw
│   └── test/
│       ├── unit/
│       │   └── order-unit-test.xml
│       └── integration/
│           └── customer-integration-test.xml
├── docs/
│   ├── README.md
│   ├── deployment-guide.md
│   └── configuration-guide.md
└── pom.xml
```

A continuacion se detallan el uso de cada carpeta.

#### Orchestrators

La carpeta orchestrators suele contener flujos que orquestan y coordinan diferentes componentes o servicios de la aplicación. Estos flujos son responsables de gestionar la lógica de negocio principal, llamando a diferentes servicios y componiendo datos, esto mantiene una capa clara para la lógica de negocio, separada de las integraciones de sistemas externos, lo que permite modificar el flujo de orquestación sin afectar las conexiones subyacentes.

#### Clients

Los clients o clientes son componentes que representan conexiones o interfaces con sistemas externos, como bases de datos, APIs de terceros o servicios internos de la empresa. Cada client encapsula la lógica de conexión y autenticación específica para un servicio. esto permite centralizar la lógica de conexión y autenticación, haciendo que la integración con sistemas externos sea reutilizable y más fácil de actualizar en un solo lugar.

#### Commons

La carpeta commons agrupa recursos compartidos y componentes reutilizables, como transformaciones de datos, configuraciones globales, utilidades, y funciones auxiliares que pueden ser utilizadas en toda la aplicación, facilita la reutilización de componentes y centraliza configuraciones comunes, lo que ayuda a evitar la duplicación de código y facilita el mantenimiento.

#### Handlers

La carpeta handlers se enfoca en el manejo de eventos y errores. Contiene flujos y subflujos que manejan situaciones especiales como errores de sistema, validaciones fallidas, y lógica de recuperación o reintentos. Centraliza la lógica de manejo de errores y eventos, lo que asegura que los errores se traten de manera consistente y facilita la actualización del manejo de errores en un solo lugar.

#### Resources
Esta carpeta se usa para almacenar recursos estáticos, como archivos de configuración, documentos, plantillas o cualquier archivo que la aplicación necesite cargar en tiempo de ejecución.

- **properties**: Esta carpeta se usa para almacenar como archivos de configuración.
- **dwl**: Aquí podremos estructurar nuestras transformaciones o módulos que utilicemos.


#### Docs

Almacenar documentación específica de la aplicación, incluyendo instrucciones de configuración, guías de despliegue o cualquier otro documento relevante.
