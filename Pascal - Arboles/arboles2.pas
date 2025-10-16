{Un sistema de gestión de correos electrónicos desea manejar los correos recibidos por
cada cliente. De cada cliente conoce su código (1 .. 1000), dirección de email y todos los
mensajes de correo que ha recibido. De cada mensaje conoce la dirección del emisor, la
fecha de envío, el asunto, el texto y si ya fue leído.
Realizar un programa que invoque a módulos para:
· Leer y almacenar los correos electrónicos en una estructura de datos eficiente
para la búsqueda por código de cliente. La lectura finaliza al ingresar el cliente 0.
De cada correo se lee el id del cliente, su dirección de correo y toda la información
del mensaje. La información debe quedar agrupada por cliente.
· Leer un código de cliente e informar la cantidad de correos sin leer
· Leer una dirección de correo e informar la cantidad de correos enviados desde
dicha dirección
}

program arboles2;
const 
	maximo = 1000;
type
	subrango = 0..maximo;
	
	cliente = record                           //cada cliente del 1 al 1000
		cod : subrango;
		email :  string;
	end;
	
	mensaje = record						//mensajes q iran en una lista dentro del arbol
		emisor : string;
		fecha : integer;
		asunto : string;
		texto : string;
		leido : boolean;
	end;
	
	lista = ^nodolista;
	nodolista = record
		dato : mensaje;
		sig : lista;
	end;
	
	datoCliente = record 
		cli : cliente;
		mensajes : lista;
	end;
	
	arbol = ^nodo;								// arbol que contiene un registro con cli y la lista de msj
	nodo = record
		dato : datoCliente;
		Hi : arbol;
		Hd : arbol;
	end;
	

	
	mensaje_leido = record
		cli : cliente;
		msj : mensaje;
	end;

procedure leermensaje(var m : mensaje_leido);
var
	i : integer;
begin
	writeln('Ingrese el cod del cliente'); readln(m.cli.cod);
	writeln('Ingrese el email del cliente');readln(m.cli.email);
	writeln('Ingrese el emisor del msj');readln(m.msj.emisor);
	writeln('Ingrese la fecha del msj (el mes)');readln(m.msj.fecha);
	writeln('Ingrese el asunto del msj');readln(m.msj.asunto);
	writeln('Ingrese el texto del msj');readln(m.msj.texto);
	writeln('Ingrese 1 si el mensaje fue leido');readln(i);
	m.msj.leido := (i = 1);
end;

procedure AgregarAdelante (var L: lista; m : mensaje_leido);
var
	nue : lista;
begin
	new(nue);
	nue^.dato := m.msj;
	nue^.sig := L;
	L := nue;
end;
	

procedure agregar (var a : arbol; m :mensaje_leido);
begin
	if (a = nil) then begin
		new(a);
		a^.dato.cli := m.cli;
		a^.dato.mensajes := nil;
		AgregarAdelante(a^.dato.mensajes,m);
		a^.Hi := nil;
		a^.Hd := nil
	end
	else begin
		if (a^.dato.cli.cod = m.cli.cod) then
			AgregarAdelante(a^.dato.mensajes,m)
		else
			if (a^.dato.cli.cod >= m.cli.cod) then
				agregar (a^.Hi,m)
			else
				agregar (a^.Hd,m);
	end;
end;


function contarnodos (L : lista) : integer;
var
	cant : integer;
begin
	if (L = nil) then
		contarnodos := -1
	else
		cant:= 0;
		while (L <> nil) do begin
			if (L^.dato.leido = false) then
				cant := cant +1;
			L := L^.sig;
		end;
		contarnodos := cant;
end;
			
function contarDesdeDireccion (L : lista ; dir : string) : integer;
var
	cant : integer;
begin
	if (L = nil) then
		contarDesdeDireccion := 0
	else begin
		cant := 0;
		while (L<> nil) do begin
			if (L^.dato.emisor = dir) then 
				cant := cant +1;
			L := L^.sig;
		end;
	end;
end;
			
function contarMSJconDIR (a : arbol; dir : string) : integer;
begin
	if (a = nil) then
		contarMSJconDIR := 0
	else
		contarMSJconDIR := contarDesdeDireccion(a^.dato.mensajes,dir) + contarMSJconDIR(a^.Hi,dir) + contarMSJconDIR(a^.Hd,dir);
end;


function cant_correos (a :arbol; c : subrango) : integer;
begin
	if (a=nil) then 
		cant_correos := -1
	else
		if (a^.dato.cli.cod = c) then 
			cant_correos := contarnodos(a^.dato.mensajes)
		else
			if (a^.dato.cli.cod <= c) then
				cant_correos(a^.Hd,c)
			else
				cant_correos(a^.Hi,c);
end;

var
	A : arbol;
	M : mensaje_leido;
	codigo: subrango;
begin
	leermensaje(M);
	while (M.cli.cod <>0) do begin
		agregar(A,M);
		leermensaje(M);
	end;
	writeln('Ingrese cod de cliente'); readln (codigo);
	writeln('El cliente tiene: ', cant_correos(A,codigo),' correos sin leer');
end.
