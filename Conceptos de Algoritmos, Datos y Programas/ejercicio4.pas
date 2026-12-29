(*
El Servicio Meteorológico Nacional (SMN) necesita un programa para administrar información de temperaturas
registradas durante el 2025 en Argentina. El SMN dispone de una estructura donde tiene almacenada la siguiente
información para cada ciudad del país: nombre, provincia a la que pertenece (1..23) y temperatura promedio
registrada para cada mes del año (en grados). La estructura se encuentra ordenada por nombre de ciudad. Se pide:
    A) Incorporar a la estructura disponible una nueva ciudad con sus 12 temperaturas promedio. La información debe
    leerse desde el teclado, y se debe conservar el orden de la estructura.
    B) Informar el código de la provincia con menor cantidad de ciudades que registran temperaturas promedio
    superior a 22 grados en el mes de enero.
    C) Informar el nombre de aquellas ciudades que registran temperatura promedio inferior a 12 grados en al menos
    4 meses del año.
*)

program ejercicio4;
Const
    meses = 12;
    provincias = 23;

Type
    vector_temperaturas = array [1..meses] of real;

    ciudad = record
        nombre: string[30];
        cod_provincia: 1..provincias;
        v_temperaturas: vector_temperaturas;
    end;

    lista = ^nodo;

    nodo = record
        dato: ciudad;
        sig: lista;
    end;

    vector_contador_provincias = array [1..provincias] of integer;



    // funciones y procedimientos

    procedure leerCiudad (var c: ciudad);
    var
        i: integer;
    begin
        writeln('Ingrese el nombre de la ciudad: ');
        readln(c.nombre);
        writeln('Ingrese el cod de la prinvincia a la que pertenece la ciudad: ');
        readln(c.cod_provincia);

        for i := 1 to meses do
        begin
            writeln('Ingrese la temperatura promedio del mes ', i);
            readln(c.v_temperaturas[i]);
        end;
    end;


    procedure cargarCiudades (var l: lista);
    begin
        // se dispone
    end;


    procedure insertarOrdenado (var l: lista; c: ciudad);
    var
        nuevo, ant, act: lista;
    begin
        new(nuevo);
        nuevo^.dato := c;
        nuevo^.sig := nil;

        // si la lista esta vacia
        if (l = nil) then
            l := nuevo
        // si la lista no esta vacia
        else begin
            // preparo punteros para recorrer
            ant := l;
            act := l;

            while (act <> nil) and (act^.dato.nombre < nuevo^.dato.nombre) do
            begin
                ant := act;
                act := act^.sig;
            end;

            // si tengo que agregar como primer elemento
            if (ant = l) then
            begin
                nuevo^.sig := l;
                l := nuevo;
            end else
            // si hay mas de 1 elem tengo inserto entre punteros
            begin   
                ant^.sig := nuevo;
                nuevo^.sig := act;
            end;

        end;
    end;


    // PUNTO A
    procedure incorporarCiudad (var l: lista);
    var
        ciu: ciudad;

    begin
        leerCiudad (ciu);
        insertarOrdenado(l, ciu);
    end;


    procedure inicializarVectorContador (var v_c: vector_contador_provincias);
    var
        i: integer;
    begin
        for i := 1 to provincias do
            v_c[i] := 0;
    end;


    procedure menorProvincia (v_cont: vector_contador_provincias; var min_prov: integer);
    var
        cant_min, i: integer;
    begin
        cant_min := v_cont[1];
        min_prov := 1;

        for i := 1 to provincias do
        begin
            if (v_cont[i] < cant_min) then
            begin
                cant_min := v_cont[i];
                min_prov := i;
            end;
        end;
    end;


    procedure recorrerListaCiudades (l: lista);
    var
        v_cont: vector_contador_provincias;
        cant_meses, i, cod_min: integer;

    begin
        inicializarVectorContador(v_cont);

        if (l <> nil) then
        begin

            while ( l <> nil) do
            begin
                cant_meses := 0;

                // PUNTO B
                if (l^.dato.v_temperaturas[1] > 22) then
                    v_cont[l^.dato.cod_provincia] := v_cont[l^.dato.cod_provincia] + 1;

                //PUNTO C   
                i := 1;
                while (i <= meses) and (cant_meses < 4) do
                begin
                    if (l^.dato.v_temperaturas[i] < 12) then
                        cant_meses := cant_meses + 1;

                    i := i + 1;
                end;

                if (cant_meses = 4) then
                    writeln('La ciudad ', l^.dato.nombre, ' tiene al menos 4 meses al anio con temp prom inferior a 12°');

                l := l^.sig;
            end;

            //PUNTO B
            menorProvincia(v_cont, cod_min);
            writeln('El cod de provinica con menor cant de ciudades es: ', cod_min)
            

        end else
            writeln('No se registran provincias cargadas');
        
    end;

var
    lis: lista;

Begin
    lis := nil;

    cargarCiudades(lis); //se dispone

    incorporarCiudad(lis);
    recorrerListaCiudades(lis);
End.
        