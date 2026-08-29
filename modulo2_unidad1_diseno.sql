
-- Tabla de clientes
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,              -- Número entero para identificar de forma única a cada cliente
    nombre VARCHAR(100) NOT NULL,            -- Texto de hasta 100 caracteres para almacenar el nombre
    perfil_bio VARCHAR(MAX),                 -- Texto largo para notas o una breve biografía
    fecha_registro DATE                      -- DATE porque solo necesitamos almacenar la fecha
);

-- Tabla de productos
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,             -- Número entero para identificar de forma única a cada producto
    descripcion VARCHAR(255) NOT NULL,       -- Texto de hasta 255 caracteres para describir el producto
    precio DECIMAL(10,2) NOT NULL,           -- DECIMAL para representar valores monetarios con 2 decimales
    esta_activo BIT NOT NULL                 -- BIT permite representar el estado activo/inactivo con 1 o 0
);