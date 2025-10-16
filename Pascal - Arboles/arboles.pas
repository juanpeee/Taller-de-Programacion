{Un sistema de gestión de correos electrónicos desea manejar los correos
recibidos por cada cliente. De cada cliente conoce su código (1 .. 1000), dirección
de email y la cantidad de correos sin leer.

Realizar un programa que invoque a módulos para:

· Leer y almacenar los clientes en una estructura de datos eficiente para la
búsqueda por código de cliente. La lectura finaliza al ingresar el cliente
1000.
· Leer un código de cliente e informar la cantidad de correos sin leer
· Imprimir todos los códigos de cliente de mayor a menor
· Leer una dirección de correo e informar si existe un cliente con esa dirección.
}

program ArbolesEjemplo;

type
	subrango = 1..1000;
	clientes = record
		cod : subrango;
		email : string;
		sin_leer : integer;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato : clientes;
		Hi : arbol;
		Hd : arbol;
	end;

procedure leer_cliente (var c : clientes);
begin
	writeln('Ingrese el codigo del cliente entre 1 y 1000: '); readln(c.cod);
	writeln('Ingrese el email del cliente: '); readln(c.email);
	writeln('Ingrese la cantidad de correos del cliente: '); readln(c.sin_leer);
end;

procedure agregar (var a : arbol; c : clientes);
begin
	if (a=nil) then begin
		new(a);
		a^.dato := c;
		a^.Hi := nil;
		a^.Hd := nil;
	end
	else 
		if (c.cod < a^.dato.cod) then
			agregar(a^.Hi,c)
		else
			agregar(a^.Hd,c);
end;

procedure cargarArbol(var a : arbol);
var
	c : clientes;
begin
	repeat
		leer_cliente(c);
		agregar(a,c);
	until (c.cod = 1000);
end;

function cantidad_correos(a :arbol; c : subrango) : integer;
begin
	if (a = nil) then
		cantidad_correos := -1
	else
		if (a^.dato.cod = c) then
			cantidad_correos := a^.dato.sin_leer
		else
			if (a^.dato.cod > c) then
				cantidad_correos := cantidad_correos(a^.Hd,c)
			else
				cantidad_correos := cantidad_correos(a^.Hi,c);
end;

procedure ImprimirDeMayorAMenor(a : arbol);
begin
	if (a <> nil) then begin
		ImprimirDeMayorAMenor(a^.Hd);
		writeln(a^.dato.cod);
		ImprimirDeMayorAMenor(a^.Hi);
	end;
end;

function buscarCorreo(a : arbol; e : string) : boolean;
var
	esta : boolean;
begin
	if (a = nil) then
		buscarCorreo := false
	else
		if (a^.dato.email = e) then
			buscarCorreo := true
		else begin
			esta := buscarCorreo(a^.Hi,e);
			if (not esta) then
				esta := buscarCorreo(a^.Hd,e);
			buscarCorreo := esta;
		end;
end;
			
			


var
	a : arbol;
	cod : subrango;
	email : string;
begin
	cargarArbol(a);
	writeln('Esciba el cod del cliente que quiere ver la cant de sus correos');
	readln(cod);
	writeln(cantidad_correos(a,cod));
	writeln('Ingrese el mail que desea comprobar'); readln(email);
	if (buscarCorreo(a,email)) then
		writeln('El email: ',email,' SI existe')
	else
		writeln('El email: ',email,' NO existe');
end.
