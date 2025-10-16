program ParcialTurnoL;

type
	rangoSucursal = 1..10;

	venta = record
		dni: integer;
		codSucursal: rangoSucursal;
		numFactura: integer;
		monto: real;
	end;
	
	regLista = record
		numFactura: integer;
		monto: real;
	end;
	
	lista = ^nodoLista;
	
	nodoLista = record
		dato: regLista;
		sig: lista;
	end;
	
	regArbol = record
		dni: integer;
		l: lista;
	end;
	
	arbol = ^nodoArbol;
	
	nodoArbol = record
		dato: regArbol;
		HI: arbol;
		HD: arbol;
	end;
	
	vector = array [rangoSucursal] of integer;
	
// --------------------- CARGA DE DATOS ------------------------- //

procedure inicializarVector(var v: vector);
var
	i: integer;
begin
	for i := 1 to 10 do
		v[i] := 0;
end;

procedure leerVenta(var v: venta);
begin
	v.dni := random(300);
	if(v.dni <> 0)then
	begin
		v.codSucursal := random(10)+1;
		v.numFactura := random(10000)+1;
		v.monto := random(2000) / (random(100)+1);
	end;
end;

procedure agregarAdelante(var l: lista; numFactura: integer; monto: real);
var
	nuevo: lista;
begin
	new(nuevo);
	nuevo^.dato.numFactura := numFactura;
	nuevo^.dato.monto := monto;
	nuevo^.sig := l;
	l := nuevo;
end;

procedure agregarAlArbol(var a: arbol; v: venta);
begin
	if(a = nil)then
	begin
		new(a);
		a^.dato.dni := v.dni;
		a^.dato.l := nil;
		agregarAdelante(a^.dato.l, v.numFactura, v.monto);
		a^.HI := nil;
		a^.HD := nil;
	end
	else if(a^.dato.dni = v.dni)then
		agregarAdelante(a^.dato.l, v.numFactura, v.monto)
	else if(v.dni < a^.dato.dni)then
		agregarAlArbol(a^.HI, v)
	else
		agregarAlArbol(a^.HD, v);
end;

procedure cargarDatos(var a: arbol; var vec: vector);
var
	v: venta;
begin
	leerVenta(v);
	while(v.dni <> 0)do 
	begin
		agregarAlArbol(a, v);
		vec[v.codSucursal] := vec[v.codSucursal] + 1;
		leerVenta(v);
	end;
end;

// --------------- IMPRESION DE DATOS ----------------- //
procedure imprimirLista(l: lista);
begin
	while(l <> nil)do
	begin
		writeln('  Num de factura: ', l^.dato.numFactura, ' | monto: ', l^.dato.monto:0:2);
		l := l^.sig;
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil)then
	begin
		imprimirArbol(a^.HI);
		writeln('DNI: ', a^.dato.dni);
		imprimirLista(a^.dato.l);
		imprimirArbol(a^.HD);
	end;
end;

procedure imprimirVector(v: vector);
var
	i: integer;
begin
	for i := 1 to 10 do
	begin
		writeln('Sucursal ', i, ' | cant: ', v[i]);
	end;
end;

// --------------- MODULO B ----------------- //
function contarFacturas(l: lista; monto: real): integer;
begin
	if(l = nil)then
		contarFacturas := 0
	else if(l^.dato.monto < monto)then
		contarFacturas := 1 + contarFacturas(l^.sig, monto)
	else
		contarFacturas := contarFacturas(l^.sig, monto);
end;

function retornarCantFacturas(a: arbol; monto: real; dni: integer): integer;
begin
	if(a = nil)then
		retornarCantFacturas := 0
	else if(a^.dato.dni = dni)then
		retornarCantFacturas := contarFacturas(a^.dato.l, monto)
	else if(dni < a^.dato.dni)then
		retornarCantFacturas := retornarCantFacturas(a^.HI, monto, dni)
	else
		retornarCantFacturas := retornarCantFacturas(a^.HD, monto, dni);
end;

// --------------- MODULO C ----------------- //
procedure retornarSiExiste(v: vector; valor: integer; var pos: integer; var existe: boolean);
begin
	if(pos <= 10)then
	begin
		if(v[pos] = valor)then
			existe := true;
		
		pos := pos + 1;
		retornarSiExiste(v, valor, pos, existe);
	end;
end;


////////////////////////////////////////////////////////////
var
	a: arbol;
	v: vector;
	monto: real;
	dni: integer;
	cant: integer;
	
	pos: integer;
	valor: integer;
	existe: boolean;
begin
	// INICIALIZO
		randomize;
		a := nil;
		inicializarVector(v);
		
	// Modulo A
		cargarDatos(a, v);
	
	// IMPRIMO 
		writeln('Arbol: ');
		imprimirArbol(a);
		writeln;
		writeln('Vector: ');
		imprimirVector(v);
		
	// Modulo B
		writeln;
		writeln('Ingrese un dni para buscar: ');
		readln(dni);
		writeln('Ingrese un monto para buscar inferiores: ');
		readln(monto);
		cant := retornarCantFacturas(a, monto, dni);
		writeln;
		writeln('Para el dni buscado hay ', cant, ' facturas inferiores al monto ingresado');
		
	// Modulo C
		writeln;
		writeln('Ingrese un valor para buscar sucursal con misma cantidad de ventas: ');
		readln(valor);
		existe := false;
		pos := 1;
		retornarSiExiste(v, valor, pos, existe);
		writeln;
		if(existe)then
			writeln('Se encontro una sucursal de la misma cantidad de ventas')
		else
			writeln('No se encontro sucursal que coincida en cantidad de ventas');
end.

