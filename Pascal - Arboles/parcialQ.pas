{Una biblioteca necesita un sistema para procesar la información de los libros. De cada libro se conoce: ISBN, código del
autor y código de género (1 a 15).

a) Implementar un módulo que lea información de los libros y retorne una estructura de datos eficiente para la
búsqueda por código de autor que contenga código de autor y una lista de todos sus libros. La lectura finaliza al
ingresar el valor 0 para un ISBN.

b) Realizar un módulo que reciba la estructura generada en el inciso a), un código de autor y un código de género.
El módulo debe retornar una lista con código de autor y cantidad de libros del código de género recibido, para
cada autor cuyo código sea superior al código de autor ingresado.

c) Realizar un módulo recursivo que reciba la estructura generada en inciso b) y retorne cantidad y código de autor
con mayor cantidad de libros.}

program abc;

type
	subrango = 1..15;

	libro = record
		ISBN : integer;
		codAutor : integer;
		codGenero : subrango;
	end;
	
	lista = ^nodo1;
	nodo1 = record
		dato : libro;
		sig : lista;
	end;
	
	
	elementos2 = record
		codAutor : integer;
		cant : integer;
	end;
	
	lista2 = ^nodo2;
	nodo2 = record
		dato : elementos2;
		sig : lista2;
	end;
		
		
	elementos = record
		codAutor : integer;
		lista : lista;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato : elementos;
		Hi : arbol;
		Hd : arbol;
	end;
	
procedure LeerLibro (var li : libro);
begin
	readln(li.ISBN);
	if (li.ISBN <> 0) then begin
		readln(li.codAutor);
		readln(li.codGenero);
	end;
end;

procedure AgregarAdelante (var L : lista; li : libro);
var
	nue : lista;
begin
	new(nue);
	nue^.dato := li;
	nue^.sig := L;
	L := nue;
end;

procedure AgregarArbol (var a : arbol; li : libro);
begin
	if (a = nil) then begin
		new(a);
		a^.Hi := nil;
		a^.Hd := nil;
		a^.dato.codAutor := li.codAutor;
		AgregarAdelante(a^.dato.lista,li);
	end
	else
		if (a^.dato.codAutor = li.codAutor) then
			AgregarAdelante(a^.dato.lista,li)
		else
			if (a^.dato.codAutor < li.codAutor) then
				AgregarArbol(a^.Hd,li)
			else
				AgregarArbol(a^.Hi,li);
end;

procedure Cargar_arbol(var a: arbol);
var
	li : libro;
begin
	LeerLibro(li);
	while (li.ISBN <> 0) do begin
		AgregarArbol(a,li);
		LeerLibro(li);
	end;
end;

procedure AgregarLista2 (var L2 :lista2; L : lista; GENERO : subrango);  //SOLO PASA SI EL ACTOR TIENE COD MENOR AL INGRESADO
var
	nue : lista2;
begin
	new(nue);
	nue^.sig :=L2;
	nue^.dato.codAutor := L^.dato.codAutor;
	nue^.dato.cant := 0;
	L2 := nue;
	while (L <> nil) do begin
		if (L^.dato.codGenero = GENERO) then
			L2^.dato.cant := L2^.dato.cant + 1;
		L := L^.sig;
	end;
end;

procedure ListaNueva(a : arbol; var L2 :lista2; Autor : integer; Genero : subrango);
begin
	if (a <> nil) then
		if (a^.dato.codAutor > Autor) then begin
			ListaNueva(a^.Hi,L2,Autor,Genero);
			AgregarLista2(L2, a^.dato.lista, genero);
			ListaNueva(a^.Hd,L2,Autor,Genero);
		end
		else
			ListaNueva(a^.Hd,L2,Autor,Genero);
end;

procedure MasLibros (L2 :lista2; var MaxAutor,MaxCant : integer);
begin
	if (L2 <> nil) then
		if (L2^.dato.cant > MaxCant) then begin
			MaxCant := L2^.dato.cant;
			MaxAutor := L2^.dato.codAutor;
		end;
		MasLibros(L2^.sig,MaxAutor,MaxCant);
end;

var
	a : arbol;
	Autor : integer;
	Genero : subrango;
	Listaa : lista2;
	MaxAutor,MaxCant : integer;
begin
	Cargar_arbol(a);
	writeln('Escriba un cod de autor y un cod de genero (entre 1 y 15)');
	readln(Autor); readln(Genero);
	ListaNueva(a,Listaa,Autor,Genero);
	MaxAutor := 0; MaxCant := 0;
	MasLibros(Listaa,MaxAutor,MaxCant);
	writeln('MaxCant');
	writeln('MaxAutor');
end.
