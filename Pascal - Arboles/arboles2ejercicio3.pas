{3. Implementar un programa modularizado para una librería. Implementar módulos para
a. Almacenar los productos vendidos en una estructura eficiente para la búsqueda por
código de producto. De cada producto deben quedar almacenados su código, la
cantidad total de unidades vendidas y el monto total. De cada venta se lee código de
venta, código del producto vendido, cantidad de unidades vendidas y precio unitario. El
ingreso de las ventas finaliza cuando se lee el código de venta -1.
b. Imprimir el contenido del árbol ordenado por código de producto.
c. Retornar el código de producto con mayor cantidad de unidades vendidas.
d. Retornar la cantidad de códigos que existen en el árbol que son menores que un valor
que se recibe como parámetro.
e. Retornar el monto total entre todos los códigos de productos comprendidos entre dos
valores recibidos (sin incluir) como parámetros.}

program Arboles2ejercicio3;

type
	productos = record
		cod : integer;
		cant : integer;
		monto : real;
	end;
	
	venta = record
		cod : integer;
		codVenta : integer;
		cant : integer;
		precio : real;
	end;
	
	elementos = record
		cod : integer;
		producto : productos;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato : elementos;
		Hi : arbol;
		Hd : arbol;
	end;
	
procedure leerVenta(var v : venta);
begin
	writeln('Ingrese el cod de la venta: '); readln(v.codVenta);
	if (v.codVenta <> -1) then begin
		writeln('Ingrese el cod del producto: '); readln(v.cod);
		writeln('Ingrese la cantidad: '); readln(v.cant);
		writeln('Ingrese el precio del producto: '); readln(v.precio);
	end;
end;

procedure Sumar_reg(var p : productos; v : venta);
begin
	p.cod := v.cod;
	p.cant := p.cant + v.cant;
	p.monto := p.monto + v.precio;
end;

procedure AgregarArbol(var a : arbol;v : venta);
begin
	if (a = nil) then begin
		new(a);
		a^.dato.cod := v.cod;
		Sumar_reg(a^.dato.producto,v);
		a^.Hi := nil;
		a^.Hd:= nil;
	end
	else begin
		if (a^.dato.cod = v.cod) then begin
			Sumar_reg(a^.dato.producto,v);
		end
		else
			if (a^.dato.cod <= v.cod) then
				AgregarArbol(a^.Hd,v)
			else  AgregarArbol(a^.Hi,v);
	end;
end;

procedure Cargar_arbol (var a : arbol);
var
	v: venta;
begin
	leerVenta(v);
	while (v.cod <> -1) do begin
		AgregarArbol(a,v);
		leerventa(v);
	end;
end;

procedure ImprimirArbol( a : arbol);										//Ejercicio B
begin
	if (a<>nil) then begin
		ImprimirArbol(a^.Hi);
		writeln(a^.dato.producto.cod);
		writeln(a^.dato.producto.cant);
		writeln(a^.dato.producto.monto);
		ImprimirArbol(a^.Hd);
	end;
end;
		
function MayorCant(a : arbol;codMAX: integer;cant : integer) : integer;		//Ejercicio C
begin
	if (a <> nil) then begin
	 MayorCant(a^.Hi,codMAX,cant);
	 MayorCant(a^.Hd,codMAX,cant);
	 if (a^.dato.producto.cant > cant) then begin
		cant := a^.dato.producto.cant;
		codMAX := a^.dato.cod;
	 end;
	 MayorCant:=codMAX;
	end;
end;

function Menores (a : arbol; codMAX : integer) : integer;					//Ejercicio D
begin
	if (a = nil) then
		Menores := 0
	else 
		if (a^.dato.cod < codMAX) then begin
			Menores := 1 + Menores(a^.Hi,codMAX) + Menores(a^.Hd,codMAX);
		end
		else
			if (a^.dato.cod = codMAX) then 
				Menores := Menores(a^.Hi,codMAX);
	
end;

function MontoTotal( a : arbol; uno,dos : integer): integer;
begin
	if ( a = nil) then
		MontoTotal := 0
	else
		if (a^.dato.cod > uno) and (a^.dato.cod < dos) then
			MontoTotal := a^.dato.producto.cant + MontoTotal(a^.Hi,uno,dos) + MontoTotal(a^.Hd,uno,dos)
		else
			if (a^.dato.cod >= dos) then
				MontoTotal := MontoTotal(a^.Hi,uno,dos)
			else
				MontoTotal := MontoTotal(a^.Hd,uno,dos);
end;
		


var
	a:arbol;
	codMAX , cant : integer;
	uno,dos : integer;
begin
	codMAX := 0; cant := 0;
	Cargar_arbol(a);
	ImprimirArbol(a);
	writeln('El prod con mas cantidad es: ',MayorCant(a,codMAX,cant));
	codMAX :=0;
	writeln('Escribe un codigo, y busca los menores a ese: ');readln(codMAX);
	writeln('Hay un total de: ',Menores(a,codMAX));
	writeln('Ingrese dos parametros, para saber el monto total entre sus productos: ');readln(uno);readln(dos);
	writeln('El monto total entre productos es: ', MontoTotal(a,uno,dos));
end.




