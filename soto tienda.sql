	create database tiendasoto;
	use tiendasoto;
drop database tiendasoto;
	-- tabla de vendedores (usuarios)
	create table vendedores (
		idvendedor int auto_increment primary key,
		nombre varchar(100),
		apellido varchar(100),
		ci varchar(20) unique,
		telefono varchar(20),
		correo varchar(100) unique,
		usuario varchar(50) unique,
		password varchar(255)
	);

	-- tabla de clientes
	create table clientes (
		idcliente int auto_increment primary key,
		nombre varchar(150),
		ci_nit varchar(20),
		correo varchar(100),
		telefono varchar(20)
	);

	-- direcciones de clientes
	create table direccionesclientes (
		iddireccion int auto_increment primary key,
		tipodireccion enum('envio','facturacion','otro'),
		direccion varchar(255),
		ciudad varchar(100),
		zona varchar(100),
		idcliente int,
		foreign key (idcliente) references clientes(idcliente)
	);

	-- contactos adicionales de clientes
	create table contactosclientes (
		idcontacto int auto_increment primary key,
		tipocontacto enum('telefono','email'),
		valorcontacto varchar(100) not null,
		idcliente int,
		foreign key (idcliente) references clientes(idcliente)
	);

	-- tipos de prendas
	create table tiposprendas (
		idtipo int auto_increment primary key,
		nombretipo varchar(100) unique
	);

	-- marcas
	create table marcas (
		idmarca int auto_increment primary key,
		nombremarca varchar(100) unique
	);

	-- tallas
	create table tallas (
		idtalla int auto_increment primary key,
		codigotalla varchar(10) unique,
		descripcion varchar(100)
	);

	-- prendas
	create table prendas (
		idprenda int auto_increment primary key,
		codigo varchar(50) unique,
		nombre varchar(150),
		descripcion text,
		preciounitario decimal(10,2),
		idtipo int,
		foreign key (idtipo) references tiposprendas(idtipo),
		idmarca int,
		foreign key (idmarca) references marcas(idmarca)
	);

	-- proveedores
	create table proveedores (
		idproveedor int auto_increment primary key,
		razonsocial varchar(150),
		nit varchar(20) unique,
		contacto varchar(100)
	);

	-- direcciones de proveedores
	create table direccionesproveedores (
		iddireccion int auto_increment primary key,
		direccion varchar(255),
		ciudad varchar(100),
		pais varchar(100),
		idproveedor int,
		foreign key (idproveedor) references proveedores(idproveedor)
	);

	-- relación proveedores - prendas
	create table proveedoresprendas (
		idproveedor int,
		idprenda int,
		primary key (idproveedor, idprenda),
		foreign key (idproveedor) references proveedores(idproveedor),
		foreign key (idprenda) references prendas(idprenda)
	);

	-- inventario
	create table inventario (
		idinventario int auto_increment primary key,
		idprenda int,
		idtalla int,
		stockactual int default 0,
		stockminimo int default 5,
		foreign key (idprenda) references prendas(idprenda),
		foreign key (idtalla) references tallas(idtalla)
	);

	-- movimientos de inventario
	create table movimientosinventario (
		idmovimiento int auto_increment primary key,
		tipo_movimiento enum('entrada','salida'),
		cantidad int,
		fecha datetime default current_timestamp,
		referencia varchar(100),
		idinventario int,
		foreign key (idinventario) references inventario(idinventario)
	);

	-- compras a proveedores
	create table compras (
		idcompra int auto_increment primary key,
		fecha datetime default current_timestamp,
		total decimal(10,2),
		idproveedor int,
		foreign key (idproveedor) references proveedores(idproveedor)
	);

	-- detalle de compras
	create table detallecompras (
		iddetallecompra int auto_increment primary key,
		idcompra int,
		idprenda int,
		idtalla int,
		cantidad int,
		preciounitario decimal(10,2),
		subtotal decimal(10,2),
		foreign key (idcompra) references compras(idcompra),
		foreign key (idprenda) references prendas(idprenda),
		foreign key (idtalla) references tallas(idtalla)
	);

	-- devoluciones de compras (tú devuelves al proveedor)
	create table devolucionescompras (
		iddevolucion int auto_increment primary key,
		idcompra int,
		fecha datetime default current_timestamp,
		motivo text,
		foreign key (idcompra) references compras(idcompra)
	);

	create table detalledevolucionescompras (
		iddetalle int auto_increment primary key,
		iddevolucion int,
		idprenda int,
		idtalla int,
		cantidad int,
		foreign key (iddevolucion) references devolucionescompras(iddevolucion),
		foreign key (idprenda) references prendas(idprenda),
		foreign key (idtalla) references tallas(idtalla)
	);

	-- ventas
	create table ventas (
		idventa int auto_increment primary key,
		fecha datetime default current_timestamp,
		tipoventa enum('contado','credito'),
		estado enum('pendiente','pagada','anulada') default 'pendiente',
		total decimal(10,2),
		idcliente int,
		foreign key (idcliente) references clientes(idcliente),
		idvendedor int,
		foreign key (idvendedor) references vendedores(idvendedor)
	);

	-- detalle de ventas
	create table detalleventas (
		iddetalle int auto_increment primary key,
		idventa int,
		idprenda int,
		idtalla int,
		cantidad int,
		preciounitario decimal(10,2),
		subtotal decimal(10,2),
		foreign key (idventa) references ventas(idventa),
		foreign key (idprenda) references prendas(idprenda),
		foreign key (idtalla) references tallas(idtalla)
	);

	-- devoluciones de ventas (cliente devuelve productos)
	create table devolucionesventas (
		iddevolucion int auto_increment primary key,
		idventa int,
		fecha datetime default current_timestamp,
		motivo text,
		foreign key (idventa) references ventas(idventa)
	);

	create table detalledevolucionesventas (
		iddetalle int auto_increment primary key,
		iddevolucion int,
		idprenda int,
		idtalla int,
		cantidad int,
		foreign key (iddevolucion) references devolucionesventas(iddevolucion),
		foreign key (idprenda) references prendas(idprenda),
		foreign key (idtalla) references tallas(idtalla)
	);

	-- pagos de clientes
	create table pagos (
		idpago int auto_increment primary key,
		fechapago datetime default current_timestamp,
		monto decimal(10,2),
		metodopago enum('efectivo','tarjeta','transferencia','qr'),
		idventa int,
		foreign key (idventa) references ventas(idventa)
	);

	-- TRIGGER 

	-- AUMENTO DE STOCK AL COMPRAR 
	delimiter //

	create trigger trg_sumar_stock_compra
	after insert on detallecompras
	for each row
	begin
		update inventario
		set stockactual = stockactual + new.cantidad
		where idprenda = new.idprenda and idtalla = new.idtalla;

		insert into movimientosinventario (tipo_movimiento, cantidad, referencia, idinventario)
		values (
			'entrada',
			new.cantidad,
			concat('compra #', new.idcompra),
			(select idinventario from inventario where idprenda = new.idprenda and idtalla = new.idtalla limit 1)
		);
	end;
	//

	delimiter ;

	-- TOTAL DE LA COMPRA 
	delimiter //

	create trigger trg_actualizar_total_compra
	after insert on detallecompras
	for each row
	begin
		update compras
		set total = (
			select sum(subtotal) from detallecompras where idcompra = new.idcompra
		)
		where idcompra = new.idcompra;
	end;
	//

	delimiter ;

	-- RESTAR STOCK AL REALIZAR UNA VENTA
	delimiter //

	create trigger trg_restar_stock_venta
	after insert on detalleventas
	for each row
	begin
		update inventario
		set stockactual = stockactual - new.cantidad
		where idprenda = new.idprenda and idtalla = new.idtalla;

		insert into movimientosinventario (tipo_movimiento, cantidad, referencia, idinventario)
		values (
			'salida',
			new.cantidad,
			concat('venta #', new.idventa),
			(select idinventario from inventario where idprenda = new.idprenda and idtalla = new.idtalla limit 1)
		);
	end;
	//

	delimiter ;

	-- TOTAL DE LA VENTA 
	delimiter //

	create trigger trg_actualizar_total_venta
	after insert on detalleventas
	for each row
	begin
		update ventas
		set total = (
			select sum(subtotal) from detalleventas where idventa = new.idventa
		)
		where idventa = new.idventa;
	end;
	//

	delimiter ;

	-- AUMENTO DE STOCK AL HACER UNA DEVOLUCION 
	delimiter //
	create trigger trg_devolucionventa_insert
	after insert on detalledevolucionesventas
	for each row
	begin
		-- aumentar stock
		update inventario
		set stockactual = stockactual + new.cantidad
		where idprenda = new.idprenda and idtalla = new.idtalla;

		-- registrar movimiento
		insert into movimientosinventario(tipo_movimiento, cantidad, referencia, idinventario)
		select 'entrada', new.cantidad, concat('devolucion venta'), i.idinventario
		from inventario i
		where i.idprenda = new.idprenda and i.idtalla = new.idtalla;
	end;
	//

	delimiter ;

	-- RESTA EL STOCK AL DEVOLVER UNA COMPRA AL PROVEEDOR
	delimiter //
	create trigger trg_devolucioncompra_insert
	after insert on detalledevolucionescompras
	for each row
	begin
		-- disminuir stock
		update inventario
		set stockactual = stockactual - new.cantidad
		where idprenda = new.idprenda and idtalla = new.idtalla;

		-- registrar movimiento
		insert into movimientosinventario(tipo_movimiento, cantidad, referencia, idinventario)
		select 'salida', new.cantidad, concat('devolucion compra'), i.idinventario
		from inventario i
		where i.idprenda = new.idprenda and i.idtalla = new.idtalla;
	end;
	//

	delimiter ;

	-- VISTAS 

	-- DATOS GENERALES DE LOS CLIENTES
	create view vw_clientes_completos as
	select 
		c.idcliente,
		c.nombre,
		c.ci_nit,
		c.correo as correo_principal,
		c.telefono as telefono_principal,
		dc.tipodireccion,
		dc.direccion,
		dc.ciudad,
		dc.zona,
		cc.tipocontacto,
		cc.valorcontacto
	from clientes c
	left join direccionesclientes dc on c.idcliente = dc.idcliente
	left join contactosclientes cc on c.idcliente = cc.idcliente;

	-- DETALLE DE ROPA 
	create view vw_inventario_detallado as
	select 
		i.idinventario,
		p.codigo as codigo_prenda,
		p.nombre as prenda,
		t.codigotalla,
		m.nombremarca,
		tp.nombretipo,
		i.stockactual,
		i.stockminimo
	from inventario i
	join prendas p on i.idprenda = p.idprenda
	join tallas t on i.idtalla = t.idtalla
	join marcas m on p.idmarca = m.idmarca
	join tiposprendas tp on p.idtipo = tp.idtipo;

	-- VENTAS REALIZADAS
	create view vw_historial_ventas as
	select 
		v.idventa,
		v.fecha,
		v.tipoventa,
		v.estado,
		v.total,
		c.nombre as cliente,
		ve.nombre as vendedor_nombre,
		ve.apellido as vendedor_apellido
	from ventas v
	join clientes c on v.idcliente = c.idcliente
	join vendedores ve on v.idvendedor = ve.idvendedor;

	-- DETALLES DE VENTA 
	create view vw_detalle_ventas as
	select 
		dv.iddetalle,
		v.idventa,
		v.fecha,
		c.nombre as cliente,
		p.nombre as prenda,
		t.codigotalla,
		dv.cantidad,
		dv.preciounitario,
		dv.subtotal
	from detalleventas dv
	join ventas v on dv.idventa = v.idventa
	join clientes c on v.idcliente = c.idcliente
	join prendas p on dv.idprenda = p.idprenda
	join tallas t on dv.idtalla = t.idtalla;

	-- PAGOS RECIBIDOS
	create view vw_pagos_ventas as
	select 
		p.idpago,
		v.idventa,
		v.fecha as fecha_venta,
		c.nombre as cliente,
		p.fechapago,
		p.monto,
		p.metodopago
	from pagos p
	join ventas v on p.idventa = v.idventa
	join clientes c on v.idcliente = c.idcliente;

	-- HISTORIAL DE COMPRA A PROVEEDORES
	create view vw_historial_compras as
	select 
		co.idcompra,
		co.fecha,
		co.estado,
		co.total,
		pr.razonsocial as proveedor
	from compras co
	join proveedores pr on co.idproveedor = pr.idproveedor;

	-- DETALLE DE COMPRAS 
	create view vw_detalle_compras as
	select 
		dc.iddetalle,
		co.idcompra,
		co.fecha,
		pr.razonsocial as proveedor,
		p.nombre as prenda,
		t.codigotalla,
		dc.cantidad,
		dc.preciounitario,
		dc.subtotal
	from detallecompras dc
	join compras co on dc.idcompra = co.idcompra
	join proveedores pr on co.idproveedor = pr.idproveedor
	join prendas p on dc.idprenda = p.idprenda
	join tallas t on dc.idtalla = t.idtalla;



    
