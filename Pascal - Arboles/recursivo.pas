program recursivo;

type
	vec = array [1..10] of integer;
	
	
procedure imprimirVEC(vector : vec; dimL : integer);
begin
	if dimL > 0 then begin
		imprimirVEC(vector,dimL-1);
		writeln(vector[dimL]);
	end;
end;

function numRandom : integer;
begin
	numRandom := random(1251)+300;
end;
	
procedure cargarVEC(var vector : vec; var dimL : integer);
var
	i : integer;
begin
	for i := 1 to 10 do 
		vector[i] := i;
	dimL:=10;
end;
	
//~ procedure secuencia(A : integer);
//~ begin
	//~ if A > 1 then 
		//~ secuencia(A-1);
	//~ writeln(A);
//~ end;

var
	NUMERO, dimL : integer;
	Vector : vec;
begin
	//~ writeln('Escriba un num mayor a 1');
	//~ readln(NUMERO);
	//~ writeln('SECUENCIA');
	//~ secuencia(NUMERO);
	cargarVEC(Vector,dimL);
	imprimirVEC(Vector,dimL);
	randomize;
	for NUMERO:= 1 to 1000 do 
		writeln(numRandom);
end.
