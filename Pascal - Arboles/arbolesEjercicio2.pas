{Implementar un programa que contenga:
a. Un módulo que lea información de los finales rendidos por los alumnos de la Facultad de
Informática y los almacene en una estructura de datos. La información que se lee es legajo,
código de materia, fecha y nota. La lectura de los alumnos finaliza con legajo 0. La estructura
generada debe ser eficiente para la búsqueda por número de legajo y para cada alumno deben
guardarse los finales que rindió en una lista.
b. Un módulo que reciba la estructura generada en a. y retorne la cantidad de alumnos con
legajo impar.
c. Un módulo que reciba la estructura generada en a. e informe, para cada alumno, su legajo y
su cantidad de finales aprobados (nota mayor o igual a 4).
c. Un módulo que reciba la estructura generada en a. y un valor real. Este módulo debe
retornar los legajos y promedios de los alumnos cuyo promedio supera el valor ingresado.
}

program Ejercicio2;

type
	finales = record
		legajo : integer;
		cod : integer;
		fecha : integer;
		nota : integer;
	end;
	
	lista = ^nodo;
	nodo = record
		elem : finales;
		sig : lista;
	end;

	elementos1 = record
		legajo : integer;
		finales : lista;
	end;
	
	arbol = ^nodo1;
	nodo1 = record
		dato : elementos1;
		Hi : arbol;
		Hd : arbol;
	end;

procedure LeerFinal (var f : finales);
begin
	writeln('Ingrese el legajo del alumno: ');
	readln(f.legajo);
	if (f.legajo <> 0) then begin
		writeln('Ingrese el codigo de la materia: ');
		readln(f.cod);
		writeln('Ingrese la fecha del examen: ');
		readln(f.fecha);
		writeln('Ingrese la nota que se saco: ');
		readln(f.nota);
	end;
end;

procedure AgregarAdelante (var L : lista; f : finales);
var
	nue : lista;
begin
	new(nue);
	nue^.elem := f;
	nue^.sig := L;
	L := nue;
end;


procedure Agregar(var a : arbol; f : finales);
begin
	if (a = nil) then begin
		new(a);
		a^.dato.legajo := f.legajo;
		AgregarAdelante(a^.dato.finales,f);
		a^.Hi := nil;
		a^.Hd := nil;
	end
	else
		if (f.legajo = a^.dato.legajo) then
			AgregarAdelante(a^.dato.finales,f)
		else
			if (f.legajo > a^.dato.legajo) then
				Agregar(a^.Hd,f)
			else
				Agregar(a^.Hi,f);
end;

procedure cargarArbol (var a: arbol);					//Ejercicio A
var
	f : finales;
begin
	LeerFinal(f);
	while (f.legajo <> 0) do begin
		Agregar(a,f);
		LeerFinal(f);
	end;
end;

function LegajoImpar(a : arbol) : integer;				//Ejercicio B
begin
	if (a = nil) then
		LegajoImpar := 0
	else begin
		if (a^.dato.legajo MOD 2 = 0) then
			LegajoImpar := 1
		else LegajoImpar := 0;
		LegajoImpar := LegajoImpar + LegajoImpar(a^.Hi) + LegajoImpar(a^.Hd);
	end;
end;
		
function BuscarEnLista(L : lista) : integer;
var
	cant : integer;
begin
	cant :=0;
	while (L <> nil) do begin
		if (L^.elem.nota >= 4) then
			cant := cant + 1;
		L := L^.sig;
	end;
	BuscarEnLista := cant;
end;

procedure InformarAlumno (a : arbol);					//Ejercicio C
begin
	if (a <> nil) then begin
		InformarAlumno(a^.Hi);
		writeln('Legajo del alumno: ',a^.dato.legajo);
		writeln('Cantidad de examenes aprobados: ',BuscarEnLista(a^.dato.finales));
		InformarAlumno(a^.Hd);
	end;
end;		

function SumaPromedios(L : lista) : real;
var
	prom : real;
	divi : integer;
begin
	divi :=0; prom :=0;
	while (L <> nil) do begin
		prom := prom + L^.elem.nota;
		divi := divi +1;
		L := L^.sig;
	end;
	prom := prom / divi;
	SumaPromedios := prom;
end;

procedure AlumnosPromedioMayor(a: arbol; v : real);			//Ejercicio D
begin
	if(a <> nil) then begin
		if (SumaPromedios(a^.dato.finales) > v) then
			writeln(a^.dato.legajo);
		AlumnosPromedioMayor(a^.Hi,v);
		AlumnosPromedioMayor(a^.Hd,v);
	end;
end;
		

var
	a : arbol;
	valor : real;
begin
	cargarArbol(a);
	writeln('La cantidad de alumnos con legajo impar es: ',LegajoImpar(a));
	InformarAlumno(a);
	writeln('Escriba el valor que quiere saber: ');readln(valor);
	AlumnosPromedioMayor(a,valor);
end.
	
	
	
	
	
