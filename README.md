# 📦 Sistema de Gestión de Inventario (SQL)

Este repositorio contiene el diseño completo y la implementación en SQL de un sistema de gestión de inventario para una empresa de ventas. El proyecto cubre el modelado relacional, la creación de tablas, la manipulación de datos y la gestión avanzada de transacciones.

---

## 🎯 Requisitos y Objetivos Cubiertos

El proyecto ha sido desarrollado siguiendo las mejores prácticas de bases de datos relacionales, incluyendo:

* **Integridad y Atomicidad:** Implementación de **transacciones** (`BEGIN/COMMIT/ROLLBACK`) para asegurar la atomicidad en la actualización del inventario tras compras o ventas.
* **Normalización:** El modelo está diseñado en **Tercera Forma Normal (3NF)** para evitar redundancia de datos.
* **Restricciones:** Uso de `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` y **restricciones CHECK** (`precio > 0`, `cantidad_inventario >= 0`) para validar la integridad de los datos.
* **Consultas Avanzadas:** Implementación de `JOINs` complejos, funciones de agregación (`SUM`, `COUNT`) y subconsultas para reportes gerenciales.

## 🏛️ Modelo Relacional

El sistema está compuesto por tres entidades principales:

| Entidad | Propósito | Llave Primaria (PK) |
| :--- | :--- | :--- |
| **Productos** | Catálogo e información de stock actual. | `id_producto` |
| **Proveedores** | Datos de contacto y suministro de las empresas. | `id_proveedor` |
| **Transacciones** | Registro de todos los movimientos de stock (`compra` o `venta`). | `id_transaccion` |

---

## 📐 Diagrama Entidad-Relación (ERD)

La estructura lógica del modelo relacional se representa a continuación. Puede visualizar este diagrama directamente en GitHub o en herramientas como [Mermaid Live Editor](https://mermaid.live/).

```mermaid
erDiagram
    PROVEEDORES {
        INT id_proveedor PK
        VARCHAR nombre
        VARCHAR email
    }

    PRODUCTOS {
        INT id_producto PK
        VARCHAR nombre
        DECIMAL precio
        INT cantidad_inventario
    }

    TRANSACCIONES {
        INT id_transaccion PK
        ENUM tipo
        DATETIME fecha
        INT cantidad
        INT id_producto FK
        INT id_proveedor FK
    }

    PROVEEDORES ||--o{ TRANSACCIONES : "suministra (1:N)"
    PRODUCTOS ||--o{ TRANSACCIONES : "es_parte_de (1:N)"

    🚀 Uso e Implementación
El archivo gestion_inventario_completo.sql contiene todo el código necesario (DDL, DML y Consultas de Ejemplo) para inicializar el proyecto.

Pasos para Ejecutar
Cargar el Archivo: Ejecute el contenido del archivo gestion_inventario_completo.sql en su gestor de bases de datos (MySQL, PostgreSQL, etc.). El script creará las tablas, las poblará con datos de ejemplo y mostrará la estructura de las consultas.

Bash

# Ejemplo en terminal usando MySQL:
mysql -u [usuario] -p < gestion_inventario_completo.sql
Transacciones: Para probar la atomicidad, ejecute el bloque de código de la sección Transacciones SQL en su cliente de base de datos.

⚙️ Tecnologías
Lenguaje: SQL Estándar.

Diseño: Modelo Entidad-Relación (ER) / Normalización 3NF.