{Correo Argentino desea analizar la información de los paquetes enviados durante 2024. De cada paquete enviado se
conoce: código de envío, DNI del emisor, DNI del receptor, cantidad de objetos en el paquete y peso del paquete en
gramos. Realice un programa que contenga e invoque a:

a. Un módulo que lea la información de paquetes enviados y retorne una estructura con todos los paquetes leídos.
La estructura debe ser eficiente para buscar por peso del paquete en gramos. La lectura finaliza al leer un paquete
con código de envío 0.

b. Un módulo que reciba la estructura generada en a) y dos valores, y retorne una lista con todos los paquetes
enviados cuyo peso está entre los dos valores recibidos.

c. Un módulo que reciba la estructura generada en a) y retorne toda la información del paquete enviado con mayor
cantidad de objetos.}

program parcial1;

type
	paquetes = record
		cod : integer;
		dniE : integer;
		dniR : integer;
		cant : integer;
		peso : integer;
	end;
	
	lista = ^nodo1;
	nodo1 = record
		dato : paquetes;
		sig : lista;
	end;	
	
	
	elementos = record
		paquetes : lista;
		peso : integer;
	end;
	
	arbol = ^nodo;
	nodo = record
		elementos : elementos;
		Hi : arbol;
		Hd : arbol;
	end;
	
	
procedure LeerPaquete(var p : paquetes);
begin
	writeln('Escriba el codigo del paquete o 0 si quiere terminar: '); readln(p.cod);
	if (p.cod <> 0) then begin
		writeln('Ingrese el dni del emisor: '); readln(p.dniE);
		writeln('Ingrese el dni del receptor: '); readln(p.dniR);
		writeln('Ingrese la cantidades de objetos: '); readln(p.cant);
		writeln('Ingrese el peso del paquete (en gramos): '); readln(p.peso);
	end;
end;

procedure AgregarAdelante (var L : lista; p:paquetes);
var
	nue : lista;
begin
	new(nue);
	nue^.dato := p;
	nue^.sig := L;
	L := nue;
end;

procedure AgregarArbol(var a : arbol; p : paquetes);
begin
	if (a=nil) then begin
		new(a);
		a^.Hi :=nil;
		a^.Hd :=nil;
		a^.elementos.paquetes := nil;
		AgregarAdelante(a^.elementos.paquetes,p);
		a^.elementos.peso := p.peso;
	end
	else
		if (a^.elementos.peso = p.peso) then
			AgregarAdelante(a^.elementos.paquetes,p)
		else
			if (a^.elementos.peso > p.peso) then
				AgregarArbol(a^.Hi,p)
			else AgregarArbol(a^.Hd,p);
end;

procedure GenerarArbol (var a : arbol);
var
	p : paquetes;
begin
	LeerPaquete(p);
	if (p.cod <> 0) then begin
		AgregarArbol(a,p);
		LeerPaquete(p);
	end
	else
		writeln('-------------------------------FIN-----------------------------------');
end;

procedure PasarLista (L : lista; var L1 : lista);
begin
	while (L <> nil) do begin
		AgregarAdelante(L1,L^.dato);
		L := L^.sig;
	end;
end;

procedure ListaNueva (a: arbol; var lista1 : lista; uno,dos : integer);
begin
	if (a<>nil) then
		if (a^.elementos.peso > uno) and (a^.elementos.peso < dos) then begin
			PasarLista(a^.elementos.paquetes,lista1);
			ListaNueva(a^.Hi,lista1,uno,dos);
			ListaNueva(a^.Hd,lista1,uno,dos);
		end
		else
			if (a^.elementos.peso >= dos) then
				ListaNueva(a^.Hi,lista1,uno,dos)
			else
				ListaNueva(a^.Hi,lista1,uno,dos);
end;


var
	a: arbol;
	uno,dos : integer;
	lista1 : lista;
	mayor : integer
begin
	GenerarArbol(a);
	lista1 := nil;
	writeln('Escriba dos pesos diferentes y retorne los paquetes entre esos pesos');
	writeln('peso 1: ');readln(uno);
	writeln('peso 2: ');readln(dos);
	ListaNueva(a,lista1,uno,dos);
	mayor := 0;
	BuscarNodoMayotCant(a,mayor);
end.



