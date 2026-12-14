\set ON_ERROR_STOP on
SET search_path TO crm, public;

INSERT INTO categorias_cliente (nombre, estado) VALUES
('Estratégico', 'activo'), ('Pyme', 'activo'), ('Individual', 'activo'), ('Antigua', 'inactivo');

INSERT INTO asesores (documento, nombres, apellidos, correo, estado, fecha_vinculacion) VALUES
('A001','Laura','Gómez','laura.gomez@ejemplo.com','activo',CURRENT_DATE - 900),
('A002','Carlos','Ruiz','carlos.ruiz@ejemplo.com','activo',CURRENT_DATE - 700),
('A003','Diana','Torres','diana.torres@ejemplo.com','activo',CURRENT_DATE - 500),
('A004','Mateo','Rojas','mateo.rojas@ejemplo.com','activo',CURRENT_DATE - 300),
('A005','Sofía','Castro','sofia.castro@ejemplo.com','activo',CURRENT_DATE - 100),
('A006','Andrés','López','andres.lopez@ejemplo.com','inactivo',CURRENT_DATE - 1000);

INSERT INTO clientes (tipo_cliente,tipo_identificacion,numero_identificacion,nombre_razon_social,
correo,telefono,ciudad,fecha_registro,estado,categoria_id,asesor_id) VALUES
('empresa','NIT','900100001','Café Horizonte SAS','contacto@cafehorizonte.test','6015550101','Bogotá',CURRENT_DATE-400,'activo',1,1),
('empresa','NIT','900100002','Textiles Andinos SAS','ventas@textilesandinos.test','6045550202','Medellín',CURRENT_DATE-350,'activo',2,1),
('persona','CC','10010001','Mariana Pérez','mariana.perez@test',NULL,'Bogotá',CURRENT_DATE-300,'activo',3,2),
('empresa','NIT','900100004','Logística del Valle','info@logisticavalle.test','6025550404','Cali',CURRENT_DATE-250,'activo',1,2),
('persona','CC','10010005','Felipe Gómez','felipe.gomez@test','3005550505','Medellín',CURRENT_DATE-200,'activo',3,3),
('empresa','NIT','900100006','Servicios del Norte','contacto@norte.test',NULL,'Barranquilla',CURRENT_DATE-150,'inactivo',2,3),
('persona','CE','E100007','Akira Tanaka','akira@test',NULL,'Bogotá',CURRENT_DATE-90,'activo',3,4),
('empresa','NIT','900100008','Cliente Sin Relaciones SAS','sinrelaciones@test',NULL,'Pereira',CURRENT_DATE-30,'activo',2,4);

INSERT INTO contactos (cliente_id,nombres,apellidos,cargo,correo,telefono,estado) VALUES
(1,'Ana','Martínez','Gerente','ana@cafehorizonte.test','3105550101','activo'),
(1,'Luis','Díaz','Compras','luis@cafehorizonte.test',NULL,'activo'),
(2,'Sara','Mejía','Directora','sara@textilesandinos.test','3115550202','activo'),
(3,'Mariana','Pérez',NULL,'mariana.perez@test',NULL,'activo'),
(4,'Jorge','Mora','Operaciones','jorge@logisticavalle.test','3125550404','inactivo');

INSERT INTO productos (codigo,nombre,tipo,precio_referencia,estado) VALUES
('P001','Licencia CRM anual','servicio',1800000,'activo'),
('P002','Implementación básica','servicio',2500000,'activo'),
('P003','Capacitación comercial','servicio',900000,'activo'),
('P004','Servidor compacto','producto',4200000,'activo'),
('P005','Soporte premium','servicio',1200000,'activo'),
('P006','Producto sin ventas','producto',350000,'activo'),
('P007','Servicio retirado','servicio',500000,'inactivo');

INSERT INTO etapas (nombre,orden,estado) VALUES
('Prospección',1,'activo'),('Calificación',2,'activo'),('Propuesta',3,'activo'),
('Negociación',4,'activo'),('Etapa histórica',5,'inactivo');

INSERT INTO oportunidades (titulo,cliente_id,asesor_id,etapa_id,fecha_creacion,fecha_esperada_cierre) VALUES
('Renovación Café Horizonte',1,1,4,CURRENT_DATE-70,CURRENT_DATE+10),
('CRM Textiles',2,1,2,CURRENT_DATE-40,CURRENT_DATE-5),
('Plan personal Mariana',3,2,1,CURRENT_DATE-20,CURRENT_DATE+20),
('Modernización Logística',4,2,3,CURRENT_DATE-15,CURRENT_DATE+30),
('Capacitación Felipe',5,3,1,CURRENT_DATE-10,CURRENT_DATE+15),
('Oportunidad sin detalle',7,4,2,CURRENT_DATE-5,CURRENT_DATE+45),
('Venta histórica Café',1,1,3,CURRENT_DATE-190,CURRENT_DATE-160),
('Venta perdida Textiles',2,1,4,CURRENT_DATE-170,CURRENT_DATE-140),
('Venta ganada Mariana',3,2,4,CURRENT_DATE-150,CURRENT_DATE-120),
('Venta perdida Logística A',4,2,3,CURRENT_DATE-130,CURRENT_DATE-100),
('Venta perdida Logística B',4,2,2,CURRENT_DATE-110,CURRENT_DATE-80),
('Venta ganada Felipe A',5,3,4,CURRENT_DATE-90,CURRENT_DATE-60),
('Venta ganada Felipe B',5,3,3,CURRENT_DATE-60,CURRENT_DATE-30),
('Valor cero Akira',7,4,1,CURRENT_DATE-8,CURRENT_DATE+25),
('Perdida Café adicional',1,1,2,CURRENT_DATE-55,CURRENT_DATE-25);

INSERT INTO detalle_oportunidad (oportunidad_id,producto_id,cantidad,precio_unitario) VALUES
(1,1,2,1700000),(1,3,1,850000),(2,2,1,2400000),(3,1,1,1800000),
(4,4,2,4000000),(5,3,2,800000),(7,1,1,1600000),(8,2,1,2300000),
(9,1,1,1750000),(10,4,1,4100000),(11,5,1,1100000),(12,3,1,900000),
(13,1,1,1800000),(14,5,1,0),(15,2,1,2500000);

UPDATE oportunidades SET estado='ganada', fecha_real_cierre=CURRENT_DATE-155 WHERE oportunidad_id=7;
UPDATE oportunidades SET estado='perdida', fecha_real_cierre=CURRENT_DATE-135,
 motivo_perdida='Presupuesto aplazado' WHERE oportunidad_id=8;
UPDATE oportunidades SET estado='ganada', fecha_real_cierre=CURRENT_DATE-115 WHERE oportunidad_id=9;
UPDATE oportunidades SET estado='perdida', fecha_real_cierre=CURRENT_DATE-95,
 motivo_perdida='Eligió otro proveedor' WHERE oportunidad_id=10;
UPDATE oportunidades SET estado='perdida', fecha_real_cierre=CURRENT_DATE-75,
 motivo_perdida='Sin aprobación interna' WHERE oportunidad_id=11;
UPDATE oportunidades SET estado='ganada', fecha_real_cierre=CURRENT_DATE-55 WHERE oportunidad_id=12;
UPDATE oportunidades SET estado='ganada', fecha_real_cierre=CURRENT_DATE-25 WHERE oportunidad_id=13;
UPDATE oportunidades SET estado='perdida', fecha_real_cierre=CURRENT_DATE-20,
 motivo_perdida='Proyecto cancelado' WHERE oportunidad_id=15;

INSERT INTO actividades (cliente_id,oportunidad_id,asesor_id,tipo,descripcion,fecha_vencimiento,estado,fecha_finalizacion,fecha_creacion) VALUES
(1,1,1,'llamada','Confirmar presupuesto',CURRENT_TIMESTAMP-INTERVAL '2 days','pendiente',NULL,CURRENT_TIMESTAMP-INTERVAL '10 days'),
(1,1,1,'correo','Enviar propuesta final',CURRENT_TIMESTAMP+INTERVAL '2 days','pendiente',NULL,CURRENT_TIMESTAMP-INTERVAL '8 days'),
(2,2,1,'reunión','Demostración',CURRENT_TIMESTAMP-INTERVAL '5 days','completada',CURRENT_TIMESTAMP-INTERVAL '5 days',CURRENT_TIMESTAMP-INTERVAL '12 days'),
(3,3,2,'tarea','Preparar cotización',CURRENT_TIMESTAMP-INTERVAL '1 hour','pendiente',NULL,CURRENT_TIMESTAMP-INTERVAL '3 days'),
(4,4,2,'llamada','Seguimiento técnico',CURRENT_TIMESTAMP+INTERVAL '5 days','pendiente',NULL,CURRENT_TIMESTAMP-INTERVAL '2 days'),
(5,5,3,'correo','Confirmar asistentes',CURRENT_TIMESTAMP+INTERVAL '1 day','cancelada',NULL,CURRENT_TIMESTAMP-INTERVAL '4 days'),
(7,NULL,4,'tarea','Actualizar datos del cliente',CURRENT_TIMESTAMP-INTERVAL '3 days','pendiente',NULL,CURRENT_TIMESTAMP-INTERVAL '6 days'),
(1,NULL,1,'reunión','Revisión de cuenta',CURRENT_TIMESTAMP-INTERVAL '20 days','completada',CURRENT_TIMESTAMP-INTERVAL '20 days',CURRENT_TIMESTAMP-INTERVAL '25 days'),
(2,NULL,1,'tarea','Llamar al contacto',CURRENT_TIMESTAMP+INTERVAL '8 days','pendiente',NULL,CURRENT_TIMESTAMP-INTERVAL '1 day'),
(3,9,2,'correo','Cierre administrativo',CURRENT_TIMESTAMP-INTERVAL '100 days','completada',CURRENT_TIMESTAMP-INTERVAL '100 days',CURRENT_TIMESTAMP-INTERVAL '110 days');
