USE examen_tecnico_cartasur;

-- 1. Crear tabla e insertar registros de ejemplo.

CREATE TABLE VENTAS(
   ID_venta      INT NOT NULL PRIMARY KEY ,
   Fecha_venta              DATETIME      ,
   Dni_cliente              VARCHAR(10)   ,
   Nombre_empleado          VARCHAR(100)  ,
   Nombre_cliente           VARCHAR(100)  ,
   Importe_total            DECIMAL(10,2) ,
   Direccion_envio_cliente  VARCHAR(100)  ,
   Direccion_sucursal_venta VARCHAR(100)  ,
   Nombre_sucursal_venta    VARCHAR(100)  ,
   Producto                 VARCHAR(100)  ,
   Cantidad                 INT
);

INSERT INTO VENTAS(
   ID_Venta, Fecha_venta, Dni_cliente, Nombre_empleado, Nombre_cliente,
   Importe_total, Direccion_envio_cliente, Direccion_sucursal_venta, Nombre_sucursal_venta,
   Producto, Cantidad
)
VALUES(
   1          , '03/19/2026'     , '42123123'    , 'Franco'  , 'Martin' ,
   900.00     , 'Buenos Aires 1' , 'Rivadavia 2' , 'Quilmes' ,
   'Cargador' , 1
),
(
   2             , '03/19/2026' , '42100023'    , 'Franco'  , 'Juan' ,
   2500.00       , 'Garay 1234' , 'Rivadavia 2' , 'Quilmes' ,
   'Auriculares' , 2
), (
   3         , '03/17/2026' , '40105553'    , 'Sergio'  , 'Lautaro' ,
   4000.00   , 'Salta 3334' , 'Rivadavia 2' , 'Quilmes' ,
   'Mochila' , 1
)

-- 2. Obtener la fecha en la que hubo mas ventas

SELECT TOP 1
CAST(Fecha_venta AS DATE) AS Fecha,
COUNT(*) AS Total_ventas
FROM VENTAS
GROUP BY CAST(Fecha_venta AS DATE)
ORDER BY Total_ventas DESC;

-- 3. Aplicar reglas de normalizacion que considerede adecuadas para mejorar el modelo

-- Nuevas tablas
CREATE TABLE DIRECCIONES(
   ID_direccion INT NOT NULL PRIMARY KEY ,
   calle        VARCHAR(100)             ,
   numero       VARCHAR(10)              ,
   localidad    VARCHAR(100)             , -- Se podria crear tambien tabla de LOCALIDADES
   cod_postal   VARCHAR(10)
)

CREATE TABLE PRODUCTOS(
   ID_producto     INT NOT NULL PRIMARY KEY ,
   Nombre          VARCHAR(100)             ,
   Precio_unitario DECIMAL(10,2) 
)

CREATE TABLE SUCURSALES(
   ID_sucursal  INT NOT NULL PRIMARY KEY ,
   Nombre       VARCHAR(100)             ,
   ID_direccion INT NOT NULL             ,
   CONSTRAINT fk_direcciones FOREIGN KEY (ID_direccion) REFERENCES DIRECCIONES(ID_direccion)
)

CREATE TABLE EMPLEADOS(
   ID_empleado INT NOT NULL PRIMARY KEY ,
   Nombre      VARCHAR(100)             ,
   ID_sucursal INT NOT NULL             ,
   CONSTRAINT fk_sucursales FOREIGN KEY (ID_sucursal) REFERENCES SUCURSALES(ID_sucursal)
)

CREATE TABLE CLIENTES(
   ID_cliente INT NOT NULL PRIMARY KEY  ,
   Dni          VARCHAR(10)             ,
   Nombre       VARCHAR(100)            ,
   Apellido     VARCHAR(100)            ,
   ID_direccion INT NOT NULL            ,
   CONSTRAINT fk_direcciones_clientes FOREIGN KEY (ID_direccion) REFERENCES DIRECCIONES(ID_direccion)
)

DROP TABLE IF EXISTS VENTAS; -- Para que no me de error el script, al haber creado la tabla VENTAS en el punto 1

CREATE TABLE VENTAS(
   ID_venta      INT NOT NULL PRIMARY KEY ,
   Fecha_venta   DATETIME                 ,
   Importe_total DECIMAL(10,2)            ,
   ID_cliente    INT NOT NULL             ,
   ID_empleado   INT NOT NULL             ,
   ID_sucursal   INT NOT NULL             ,
   CONSTRAINT fk_clientes          FOREIGN KEY (ID_cliente)  REFERENCES CLIENTES(ID_cliente),
   CONSTRAINT fk_empleados         FOREIGN KEY (ID_empleado) REFERENCES EMPLEADOS(ID_empleado),
   CONSTRAINT fk_sucursales_ventas FOREIGN KEY (ID_sucursal) REFERENCES SUCURSALES(ID_sucursal)
);

CREATE TABLE DETALLE_VENTAS(
   ID_detalle INT NOT NULL PRIMARY KEY ,
   ID_venta        INT NOT NULL        ,
   ID_producto     INT NOT NULL        ,
   Cantidad        INT                 ,
   Precio_unitario DECIMAL(10,2)       ,
   CONSTRAINT fk_ventas    FOREIGN KEY (ID_venta)    REFERENCES VENTAS(ID_venta),
   CONSTRAINT fk_productos FOREIGN KEY (ID_producto) REFERENCES PRODUCTOS(ID_producto)
)