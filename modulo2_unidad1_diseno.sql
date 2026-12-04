CREATE TABLE clientes (
    -- INTEGER permite identificar a cada cliente con un número entero.
    id_cliente INTEGER PRIMARY KEY,
    -- VARCHAR(100) admite nombres de longitud variable de hasta 100 caracteres.
    nombre VARCHAR(100),
    -- TEXT permite guardar biografías o notas largas.
    perfil_bio TEXT,
    -- DATE guarda la fecha de registro sin incluir la hora.
    fecha_registro DATE
);

CREATE TABLE productos (
    -- INTEGER permite identificar a cada producto con un número entero.
    id_producto INTEGER PRIMARY KEY,
    -- VARCHAR(255) permite escribir descripciones de hasta 255 caracteres.
    descripcion VARCHAR(255),
    -- DECIMAL(10,2) guarda precios exactos con hasta ocho dígitos enteros y dos decimales.
    precio DECIMAL(10,2),
    -- BOOLEAN indica si el producto está a la venta (TRUE) o inactivo (FALSE).
    esta_activo BOOLEAN NOT NULL
);
