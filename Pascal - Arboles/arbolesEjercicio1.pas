{Escribir un programa que:
a. Implemente un módulo que genere aleatoriamente información de ventas de un comercio.
Para cada venta generar código de producto, fecha y cantidad de unidades vendidas. Finalizar
con el código de producto 0. Un producto puede estar en más de una venta. Se pide:
	i. Generar y retornar un árbol binario de búsqueda de ventas ordenado por código de
producto. Los códigos repetidos van a la derecha.
	ii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por
código de producto. Cada nodo del árbol debe contener el código de producto y la
cantidad total de unidades vendidas.
	iii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por
código de producto. Cada nodo del árbol debe contener el código de producto y la lista de
las ventas realizadas del producto.
				Nota: El módulo debe retornar TRES árboles.
b. Implemente un módulo que reciba el árbol generado en i. y una fecha y retorne la cantidad
total de productos vendidos en la fecha recibida.
c. Implemente un módulo que reciba el árbol generado en ii. y retorne el código de producto
con mayor cantidad total de unidades vendidas.
c. Implemente un módulo que reciba el árbol generado en iii. y retorne el código de producto
con mayor cantidad de ventas.
}

program ejercicio1;

type
	venta = record
		cod : integer;
		fecha : integer;
		cant : integer;
	end;
	
	arbol1 = ^nodo1;
	nodo1 = record
		dato : venta;
		Hi : arbol1;
		Hd : arbol1;
	end;
	
	elementos2 = record
		cod : integer;
		cant : integer;
	end;
	
	arbol2 = ^nodo2;
	nodo2 = record
		dato : elementos2;
		Hi : arbol2;
		Hd : arbol2;
	end;
	
	lista = ^nodo;
	nodo = record
		elem : venta;
		sig : lista;
	end;
	
	elementos3 = record
		cod : integer;
		ventas : lista;
	end;
	
	arbol3 = ^nodo3;
	nodo3 = record
		dato : elementos3;
		Hi : arbol3;
		Hd : arbol3;
	end;
	
	
	
	
procedure ventaAle(var v: venta);
begin
	v.cod := random(11);
	if (v.cod <>0) then begin
		v.fecha := random(12) +1;
		v.cant := random(100)+1;
	end;
end;

procedure agregar(var a : arbol1; v : venta);
begin
	if (a = nil) then begin
		new(a);
		a^.dato :=v;
		a^.Hi := nil;
		a^.Hd := nil;
	end
	else 
		if (a^.dato.cod > v.cod) then
			agregar(a^.Hi,v)
		else
			agregar(a^.Hd,v);
end;

procedure generar_arbol1 (var a: arbol1);
var
	v : venta;
begin
	ventaAle(v);
	while (v.cod <> 0) do begin
		agregar(a,v);
		ventaAle(v);
	end;
end;

procedure agregar2(var a:arbol2 ; v : venta);
begin
	if (a = nil) then begin
		new(a);
		a^.Hi := nil;
		a^.Hd := nil;
		a^.dato.cod := v.cod;
		a^.dato.cant := v.cant;
	end
	else 
		if (a^.dato.cod = v.cod) then
			a^.dato.cant := a^.dato.cant + v.cant
		else
			if (v.cod >= a^.dato.cod) then
				agregar2(a^.Hd,v)
			else
				agregar2(a^.Hi,v);
end;

procedure generar_arbol2(var a : arbol2);
var
	v : venta;
begin
	ventaAle(v);
	while (v.cod <> 0) do begin
		agregar2(a,v);
		ventaAle(v);
	end;
end;
	
procedure AgregarAdelante(var L : lista; v :venta);
var
	nue : lista;
begin
	new(nue);
	nue^.elem := v;
	nue^.sig := L;
	L := nue;
end;
	
procedure agregar3 (var a:arbol3; v:venta);
begin
	if (a = nil) then begin
		new(a);
		a^.dato.cod := v.cod;
		AgregarAdelante(a^.dato.ventas,v);
		a^.Hi := nil;
		a^.Hd := nil;
	end
	else
		if (a^.dato.cod = v.cod) then
			AgregarAdelante(a^.dato.ventas,v)
		else
			if (v.cod >= a^.dato.cod) then
				agregar3(a^.Hd,v)
			else
				agregar3(a^.Hi,v);
end;

procedure generar_arbol3(var a : arbol3);
var
	v : venta;
begin
	ventaAle(v);
	while (v.cod <> 0) do begin
		agregar3(a,v);
		ventaAle(v);
	end;
end;

procedure imprimirArbol (a:arbol1);
begin
	if (a<>nil) then begin
		imprimirArbol(a^.Hi);
		writeln('codigo: ',a^.dato.cod);
		writeln('fecha: ',a^.dato.fecha);
		writeln('cantidad: ',a^.dato.cant);
		imprimirArbol(a^.Hd);
	end;
end;

procedure imprimirArbol2 (a:arbol2);
begin
	if (a<>nil) then begin
		imprimirArbol2(a^.Hi);
		writeln('codigo: ',a^.dato.cod);
		writeln('cantidad: ',a^.dato.cant);
		imprimirArbol2(a^.Hd);
	end;
end;

procedure imprimirLista(L :lista);
begin
	while (L <> nil) do begin
		writeln('codigo lista: ',L^.elem.cod);
		writeln('fecha lista: ',L^.elem.fecha);
		writeln('cantidad lista: ',L^.elem.cant);
		L := L^.sig;
	end;
end;

procedure imprimirArbol3 (a:arbol3);
begin
	if (a<>nil) then begin
		imprimirArbol3(a^.Hi);
		writeln('codigo: ',a^.dato.cod);
		imprimirLista(a^.dato.ventas);
		imprimirArbol3(a^.Hd);
	end;
end;

procedure todo(var a : arbol1; var a2 : arbol2; var a3 : arbol3);									//EJERCICIO A
begin
	a := nil;
	a2 := nil;
	a3 := nil;
	generar_arbol1(a);
	imprimirArbol(a);
	writeln('----------------------------------ARBOL 2------------------------------------------');
	generar_arbol2(a2);
	imprimirArbol2(a2);
	writeln('----------------------------------ARBOL 3------------------------------------------');
	generar_arbol3(a3);
	imprimirArbol3(a3);
end;

function productosEnFecha(a: arbol1; f: integer): integer;											//EJERCICIO B
begin
    if (a = nil) then
        productosEnFecha := 0
    else begin
        if (a^.dato.fecha = f) then
            productosEnFecha := a^.dato.cant
                                + productosEnFecha(a^.HI, f)
                                + productosEnFecha(a^.HD, f)
        else
            productosEnFecha := productosEnFecha(a^.HI, f)
                                + productosEnFecha(a^.HD, f);
    end;
end;
			
function RecorrerLista(L : lista) : integer;
var
	suma : integer;
begin
	suma := 0;
	while (L <> nil) do begin
		suma := L^.elem.cant;
		L := L^.sig;
	end;
	RecorrerLista := suma;
end;

procedure BuscarMayorCant (a3 : arbol3; max : integer; var codMax : integer);					//EJERCICIO D
var
	cant : integer;
begin
	if (a3<>nil) then begin
		cant := RecorrerLista(a3^.dato.ventas);
		if (cant > max) then begin
			max :=cant;
			codMax := a3^.dato.cod;
		end;
		BuscarMayorCant(a3^.Hi,max,codMax);
		BuscarMayorCant(a3^.Hd,max,codMax);
	end;
end;
	



var
	a : arbol1;
	a2 : arbol2;
	a3 : arbol3;
	fecha : integer;
	max : integer;
	cod : integer;
begin
	randomize;
	todo(a,a2,a3);
	writeln('Ingrese una fecha (mes)');readln(fecha);
	writeln('cantidad de prod en fecha: ',productosEnFecha(a,fecha));
	max := -1;
	cod := -1;
	BuscarMayorCant(a3,max,cod);
	writeln;
	writeln('El prod con mas ventas del arbol 3 tiene el codigo: ',cod);
end.
