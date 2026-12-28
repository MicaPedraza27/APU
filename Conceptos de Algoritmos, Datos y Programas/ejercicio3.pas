(* 
Una obra social necesita un sistema para procesar las recetas de medicamentos de sus afiliados. Para ellos dispone
de una estructura donde almacena toda la información de las mismas. De cada receta se conoce nro de Afiliado, fecha de prescripción,
nro de matrícula del médico y la información de los medicamentos recetados en dicha receta (a lo sumo 4). De cada medicamento se
conoce código, descripción, cantidad, precio unitario y porcentaje de cobertura de la obra social. La información de las recetas se
encuentra ordenada por nro de afiliado y un afiliado puede tener muchas recetas.

Se pide: 
    A. Realizar una nueva estructura donde figure para cada afiliado (no deben repetirse) el monto total que debe
    cubrir la obra social entre todos los medicamentos prescriptos a ese afiliado.
    B. Realizar un módulo que reciba la estructura generada en A y calcule los dos afiliados con más gastos para la obra social.
    C. Informar la cantidad de recetas cuya matricula del medico tiene al menos 3 digitos pares y contiene 3 medicamentos recetados.
*)

program ejercicio3;
Const
    df_medicamentos = 4;

Type

    info_medicamento = record
        codigo: integer;
        descripcion: string;
        cantidad: integer;
        precio_uni: real;
        porcentaje_cober: integer;
    end;

    vector_medicamentos = array [1..df_medicamentos] of info_medicamento;

    receta = record 
        nro_afiliado: longint;
        fecha_pres: string;
        nro_matricula: longint;
        medicamentos: vector_medicamentos;
        dl_vector: integer;
    end;

    lista_recetas = ^nodo_receta;

    nodo_receta = record
        dato: receta;
        sig: lista_recetas;
    end;


    afiliado = record
        numero: integer;
        monto_a_cubrir: real;
    end;

    lista_afiliados = ^nodo_afiliado;

    nodo_afiliado = record
        dato: afiliado;
        sig: lista_afiliados;
    end;



    

    // funciones y procedimientos

    procedure cargarRecetas (var l_rec: lista_recetas);
    begin
        // se dispone
    end;


    procedure agregarAtras (var pri, ult: lista_afiliados; a: afiliado);
    var
        nuevo: lista_afiliados;

    begin
        new(nuevo);
        nuevo^.dato := a;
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


    // PUNTO C
    function tresDigitosPares (numero: integer) : boolean;
    var
        cant: integer;
    begin
        cant := 0;

        while (numero <> 0) AND (cant < 3) do
        begin
            if ( (numero MOD 10) MOD 2 = 0 ) then
                cant := cant + 1;
            
            numero := numero DIV 10;
        end;

        if (cant = 3) then
            tresDigitosPares := true
        else 
            tresDigitosPares := false;
    end;


    // PUNTO A
    procedure recorrerListaRecetas (l_rec: lista_recetas; var pri: lista_afiliados);
    var
        afi: afiliado;
        i, cant_recetas: integer;
        ult: lista_afiliados;

    begin
        ult := nil;

        if (l_rec <> nil) then
        begin
            
            cant_recetas := 0;

            while (l_rec <> nil) do
            begin
                afi.numero := l_rec^.dato.nro_afiliado;
                afi.monto_a_cubrir := 0;

                while (l_rec <> nil) and (l_rec^.dato.nro_afiliado = afi.numero) do
                begin
                    for i := 1 to l_rec^.dato.dl_vector do
                        afi.monto_a_cubrir := afi.monto_a_cubrir +
                                            ((l_rec^.dato.medicamentos[i].cantidad *
                                            l_rec^.dato.medicamentos[i].precio_uni *
                                            l_rec^.dato.medicamentos[i].porcentaje_cober) / 100);

                    if (l_rec^.dato.dl_vector = 3) and (tresDigitosPares(l_rec^.dato.nro_matricula)) then
                        cant_recetas := cant_recetas + 1;

                    l_rec := l_rec^.sig;
                end;
                agregarAtras(pri, ult, afi);

            end;

            writeln('La cantidad de recetas es: ', cant_recetas);

        end else
            writeln('No hay recetas cargadas');

    end;


    // PUNTO B
    procedure calcularDosMaximos (l_afi: lista_afiliados; var max1_nroAfi, max2_nroAfi: integer);
    var
        max1_monto, max2_monto: real;
    begin
         max1_monto := -1;
         max2_monto := -1;

        if (l_afi <> nil) then
        begin
            while (l_afi <> nil) do
            begin
                if (l_afi^.dato.monto_a_cubrir > max1_monto) then
                begin
                    max2_monto := max1_monto;
                    max2_nroAfi := max1_nroAfi;
                    max1_monto := l_afi^.dato.monto_a_cubrir;
                    max1_nroAfi := l_afi^.dato.numero;
                end else
                begin
                    if (l_afi^.dato.monto_a_cubrir > max2_monto) then
                    begin
                        max2_monto := l_afi^.dato.monto_a_cubrir;
                        max2_nroAfi := l_afi^.dato.numero;
                    end;
                end;

                l_afi := l_afi^.sig;
            end;
        end;
         
    end;



Var
    l_r: lista_recetas;
    l_a: lista_afiliados;

    max1, max2: integer;

begin  
    l_r := nil;
    l_a := nil;

    max1 := -1;
    max2 := -1;

    cargarRecetas(l_r);
    recorrerListaRecetas(l_r, l_a);

    calcularDosMaximos(l_a, max1, max2);
    if (max1 <> -1) then
    begin
        writeln('El nro de afiliado que mas cobertura recibe de la obra social es el: ', max1);
        if (max2 <> -1) then
            writeln('El segundo nro de afiliado que mas cobertura recibe de la obra social es el: ', max2);
    end else
        writeln('No se registran afiliados cargados');
   
End.
