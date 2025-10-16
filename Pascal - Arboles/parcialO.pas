{ MrStore requiere procesar las compras realizadas por sus clientes durante el año 2024.

a) Implementar un módulo que lea compras de productos. De cada compra se lee código del producto, código de
cliente, día y mes. La lectura finaliza con el código de cliente 0. Se sugiere utilizar el módulo leerCompra(). El módulo
debe retornar un vector donde se almacenen las compras agrupadas por mes. Las compras de cada mes deben quedar
almacenadas en un árbol binario de búsqueda ordenado por código de producto.

b) Implementar un módulo recursivo que reciba el vector generado en a) y retorne el mes con mayor cantidad de
compras.

c) Implementar un módulo que reciba el vector generado en a), un número de mes y un código de producto, y
retorne si fue comprado o no el producto ingresado en el mes recibido.

NOTA: Implementar el programa principal, que invoque a los incisos a, b y c.}


program parcialO;

type
	subrango_dia = 1..30;
	subrango_mes = 1..12;
	
	compra = record
		cod_producto : integer;
		cod_cliente : integer;
		dia : subrango_dia;
		mes : subrango_mes;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato : compra;
		Hi : arbol;
		Hd : arbol;
	end;
	
	vector = array [subrango_mes] of arbol;





procedure leerCompra(var c : compra);
begin
	c.cod_cliente := Random(200);
	if (c.cod_cliente <> 0) then begin
		c.dia := Random (30) +1;
		c.mes := random(12)+1;
		c.cod_producto := random(100) +1000;
	end;
end;


procedure AgregarArbol (var a : arbol; c :compra);
begin
	if (a = nil) then begin
		new(a);
		a^.dato := c;
		a^.Hi := nil;
		a^.Hd := nil;
	end
	else
		if (a^.dato.cod_producto >= c.cod_producto) then
			AgregarArbol(a^.Hi,c)
		else
			AgregarArbol(a^.Hd,c);
end;

procedure CargarVec (var v : vector);
var
	i : integer;
	c : compra;
begin
	for i := 1 to 12 do 				//Inicializar vector 
		v[i] := nil;
	leerCompra(c);
	while (c.cod_cliente <> 0) do begin
		AgregarArbol(v[c.mes],c);
		leerCompra(c);
	end;
end;

function ContarNodos(a : arbol) : integer;
begin
	if (a=nil) then
		ContarNodos := 0
	else
		ContarNodos := 1 + ContarNodos(a^.Hi) + ContarNodos(a^.Hd);
end;

procedure ContarMes (v : vector;i : integer; var mes_max : integer; cant_max : integer);
var
	cant_act : integer;
begin
	if (i < 13) then begin
		cant_act := ContarNodos(v[i]);
		if (cant_act > cant_max) then begin
			cant_max := cant_act;
			mes_max := i;
		end;
		ContarMes(v,i+1,mes_max,cant_max);
	end;
end;
	
function BuscarProducto (a : arbol ; cod : integer) : boolean;
begin
	if (a = nil) then
		BuscarProducto := false
	else
		if (a^.dato.cod_producto = cod)then
			BuscarProducto := true
		else
			if (a^.dato.cod_producto < cod) then
				BuscarProducto := BuscarProducto (a^.Hd,cod)
			else
				BuscarProducto := BuscarProducto (a^.Hi,cod)
end;

var
	v : vector;
	mes_max: integer;
	cant_max : integer;
	mes , cod : integer;
begin
	Randomize;
	CargarVec(v);							//Ejercicio A
	mes_max := -1;
	cant_max := -1;
	ContarMes(v,1,mes_max,cant_max);
	writeln('el mes con mas ventas es: ', mes_max);
	writeln('Ingrese un mes y un codigo de producto: ');
	readln(mes);
	readln(cod);
	if (BuscarProducto(v[mes],cod) = true) then
		writeln ('El producto esta')
	else
		writeln('El producto no esta');
end.
	
	
	
	
