(* El Observatorio Astronómico de La Plata ha realizado un relevamiento sobre los distintos objetos astronómicos observados durante el año 2015.
* Los objetos se clasifican en 6 categorías: 1:estrellas, 2: planetas, 3: satélites, 4: galaxias, 5: asteroides. 6: cometas.
* Al observar un objeto, se registran los siguientes datos: código del objeto, categoría del objeto (1..6), nombre del objeto, distancia a la
* Tierra (medida en años luz), nombre del descubridor y año de descubrimiento.
* 
* 	A. Desarrolle un programa que lea y almacene la información de los objetos que han sido observados. Dicha información se lee hasta encontrar
* 	un objeto de código -1 (el cual no debe procesarse). La estructura generada debe mantener el orden en el que fueron leído los datos.
* 
* 	B. Una vez leído y almacenados todos los datos, se pide realizar un reporte con la siguiente información:
* 		1. Los códigos de los dos objetos más cercanos a la tierra que se hayan observado.
* 		2. La cantidad de objetos observados por cada categoría.  *)


program recursantesSegundaFecha2026;
Const
	cant_categorias = 6;
	
Type

	objeto = record
		codigo: integer;
		categoria: integer;
		nombre: string[15];
		distancia: real;
		nombre_desc: string[30];
		anio_desc: integer;
	end;
	
	vector_contador_cat = array [1..cant_categorias] of integer;
	
	lista = ^nodo;
	
	nodo = record
		dato: objeto;
		sig: lista;
	end;
	
	
	
	// funciones y procedimientos
	
	procedure leerObjeto (var obj: objeto);
	begin
		writeln('Ingrese la categoria: ');
		readln(obj.categoria);
		writeln('Ingrese el nombre del objeto: ');
		readln(obj.nombre);
		writeln('Ingrese la distancia del objeto a la Tierra: ');
		readln(obj.distancia);
		writeln('Ingrese el nombre del descubridor: ');
		readln(obj.nombre_desc);
		writeln('Ingrese el año del descubrimiento: ');
		readln(obj.anio_desc);
	end;
	
	
	procedure inicializarVectorContador (var vcc: vector_contador_cat);
	var
		i: integer;
	begin
		for i := 1 to cant_categorias do
			vcc[i] := 0;
	end;
	
	
	procedure agregarAtras (var pri, ult: lista; obj: objeto);
	var
		nuevo: lista;
	begin
		new(nuevo);
		nuevo^.dato := obj;
		nuevo^.sig := nil;
		
		if (pri = nil) then
		begin
			pri := nuevo;
			ult := nuevo;
		end else
		begin
			ult^.sig := nuevo;
			ult := nuevo;
		end;
	end;
	
	
	procedure buscarDosMinimos(var codigo_min1, codigo_min2: integer; var distancia_min1, distancia_min2: real; obj: objeto);
	begin
		if (obj.distancia < distancia_min1) then
		begin
			distancia_min2 := distancia_min1;
			codigo_min2 := codigo_min1;
			distancia_min1 := obj.distancia;
			codigo_min1 := obj.codigo;
		end else
		begin
			if (obj.distancia < distancia_min2) then
			begin
				distancia_min2 := obj.distancia;
				codigo_min2 := obj.codigo;
			end;
		end;
	end;
	
	
	procedure generarListaYReportar (var primero: lista);
	var
		o: objeto;
		ultimo: lista;
		vec_cc: vector_contador_cat;
		cod_min1, cod_min2: integer;
		dist_min1, dist_min2: real;
		i: integer;
		
	begin
		ultimo := primero;
		
		inicializarVectorContador(vec_cc);
		
		dist_min1 := 999;
		dist_min2 := 999;
		cod_min1 := -1;
		cod_min2 := -1;
		
		writeln('Ingrese el código del objeto: ');
		readln(o.codigo);
		
		while (o.codigo <> -1) do
		begin
			leerObjeto(o);
			
			agregarAtras(primero, ultimo, o);
			
			vec_cc[o.categoria] := vec_cc[o.categoria] + 1;
			
			buscarDosMinimos(cod_min1, cod_min2, dist_min1, dist_min2, o);
		
			writeln('Ingrese el código del objeto: ');
			readln(o.codigo);
		end;
		
		if (cod_min1 <> -1) then
		begin
			writeln('El objeto con menor distancia a la Tierra tiene el codigo ', cod_min1);
			
			if (cod_min2 <> -1) then
				writeln('El segundo objeto más cercano a la tierra tiene el codigo ', cod_min2)
			else
				writeln('No un segundo hay objeto registrado mas cercano a la Tierra.');
				
		end else
			writeln('No hay objetos registrados');
			
		
		for i := 1 to cant_categorias do
			writeln('La categoria ', i, ' tiene registrada ', vec_cc[i], ' cantidad de objetos');
		
	end;


Var
	l: lista;
	
Begin
	l := nil;
	generarListaYReportar(l);
End.