program ejercicio2;

type
	lista = ^nodo;
	nodo = record
		elem : integer;
		sig : lista;
	end;

procedure AgregarAdelante(var L : lista ; num :integer);
var
	nue : lista;
begin
	new (nue);
	nue^.elem:= num;
	nue^.sig := L;
	L := nue;
end;

function Aleatorio : integer;
begin
	Aleatorio := random (101) + 100;
end;

procedure GeneraLista(var L : lista);            // Ejercicio A
var
	a : integer;
begin
	a := Aleatorio;
	if a<>100 then begin
		AgregarAdelante(L,a);
		GeneraLista(L);
	end;
end;

procedure Imprimir (Lista :lista);                 // Ejercicio C
begin
	While (Lista<>nil) do begin
		writeln(Lista^.elem);
		Lista := Lista^.sig;
	end;
end;

procedure ImprimirRecursivo (Lista :lista);        // Ejercicio B
begin
	if (Lista<> nil) then begin
		ImprimirRecursivo(Lista^.sig);
		writeln(Lista^.elem);
	end;
end;

function Minimo (L :lista) : integer;  				// Ejercicio D (resolver)
var
	min : integer;
begin
	if (L = nil) then begin
		writeln('Lista vacia');
		Minimo := 999;
		end
	else
		if(L^.sig = nil) then
			Minimo := L^.elem
		else 
			min := Minimo(L^.sig);
			if (L^.elem <min) then
				Minimo := L^.elem
			else Minimo := min;
end;

function Esta(L : lista; num : integer) : boolean;	   //Ejercicio E
begin
	if (L = nil) then 
		Esta := False
	else if (L^.elem = num) then
			Esta := True
		else Esta := Esta(L^.sig,num);
end;
	

var
	L : lista;
	num : integer;

begin
	L:= nil;
	randomize;
	GeneraLista(L);
	Imprimir(L);
	writeln('LISTA INVERSA');
	ImprimirRecursivo(L);
	writeln('-------------------------------------------');
	writeln ('EL MINIMO ES = ', Minimo(L));
	writeln('Ingrese un numero del 100 al 200');
	read(num);
	if (Esta(L,num) = True) then 
		writeln('El numero ingresado esta')
	else
		writeln('El numero no esta');
	
end.
