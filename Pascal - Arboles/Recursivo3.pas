program Recursivo3;

type
	vector = array [1..20] of integer;


function numRandom : integer;							//Ejercicio A
begin
	numRandom := random(1251)+300;
end;

procedure cargarVec(var V: vector; dimL : integer);
begin
	if dimL >= 1 then begin
		cargarVec(V,dimL-1);
		V[dimL] := numRandom;
	end;
end;

Procedure seleccion ( var v: vector; dimL: integer);

var i, j, pos: integer; item : integer;	
		
begin
 for i:=1 to (dimL-1) do begin        {busca el mínimo y guarda en pos la posición}
          pos := i;
          for j := i+1 to dimL do
             if v[ j ] < v[ pos ] then pos:=j;

         {intercambia v[i] y v[p]}
         item := v[ pos ];   
         v[ pos ] := v[ i ];   
         v[ i ] := item;
      end;
end;


var
	dimL : integer;
	vec : vector;
	i : integer;
begin
	dimL:= 20;
	randomize;
	cargarVec(vec,dimL);
	for i := 1 to 20 do 
		writeln(vec[i]);
	seleccion(vec,dimL);
	writeln('Vector ordenado: ');
	for i := 1 to 20 do 
		writeln(vec[i]);
	writeln(21 div 2);
end.
