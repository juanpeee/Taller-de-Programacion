{2.- El administrador de un edificio de oficinas cuenta, en papel, con la información del pago de
las expensas de dichas oficinas.
Implementar un programa que invoque a módulos para cada uno de los siguientes puntos:
a. Genere un vector, sin orden, con a lo sumo las 300 oficinas que administra. De cada oficina
se ingresa el código de identificación, DNI del propietario y valor de la expensa. La lectura
finaliza cuando se ingresa el código de identificación -1, el cual no se procesa.
b. Ordene el vector, aplicando el método de inserción, por código de identificación de la
oficina.
c. Ordene el vector aplicando el método de selección, por código de identificación de la oficina.
}

program practica;
const
	dimF =30;

type
	oficina = record
		codID,DNI:integer;
		expensa:real;
	end;
	vec =array [1..dimF] of oficina;

procedure leerofi(var o:oficina);
begin 
	writeln('EL codigo de identificación es: ');
	readln(o.codID);
	if (o.codID <> -1) then begin
		writeln('EL dni es: ');
		read (o.DNI);
		writeln ('La cantidad de la expensa es: ');
		read(o.expensa);
	end;
end;

procedure cargarVec (var v:vec; var dimL:integer);
var
	ofi:oficina;
begin
	dimL:=0;
	leerofi(ofi);
	while (ofi.codID<>-1) do begin
		dimL:=dimL+1;
		v[dimL]:=ofi;
		leerofi(ofi);
	end;
end;

procedure ImprimirVec(vector1:vec;dimL:integer);
var
	i:integer;
begin
	for i:=1 to dimL do begin
		writeln('EL codigo de identificación es: ',vector1[i].codID);
		writeln('EL dni es: ',vector1[i].dni);
		writeln('El valor de la expensa es: ',vector1[i].expensa);
	end;
end;

procedure seleccion(var v:vec; var dimL:integer);
var
	i,j,pos:integer;
	item:integer;
	expensa:real;
	dni:integer;
begin
	for i :=1 to dimL-1 do begin
		pos:=i;													//se para en la primera pos
		for j:=i+1 to dimL do 									//va desde las pos hacia todas las siguientes
			if v[j].codID< v[pos].codID then pos:=j;			//va guardando la mas chica en J
		item:=v[pos].codID;
		expensa:=v[pos].expensa;
		dni:=v[pos].DNI;
		v[pos].codID := v[i].codID;
		v[pos].expensa :=v[i].expensa;
		v[pos].DNI := v[i].DNI;				//intercambia
		v[i].codID:=item;
		v[i].expensa:=expensa;
		v[i].DNI:=dni;
	end;
end;

var
	vector:vec;
	dimL:integer;
begin
	cargarVec(vector,dimL);
	seleccion(vector,dimL);
	ImprimirVec(vector,dimL);
end.
