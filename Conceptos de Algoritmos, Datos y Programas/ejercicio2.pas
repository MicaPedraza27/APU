(* Un comercio dispone de la información de sus ventas. De cada venta se conoce: código de producto, DNI del cliente, fecha, cantidad y precio unitario. La información está ordenada por DNI. Implementar un programa que genere una nueva estructura de datos que contenga DNI del cliente, cantidad todal de compras que realizó y el monto total en compras. *)

program ejercicio2;
Type
    venta = record
        cod_prod: integer;
        dni_cliente: longint;
        fecha: string;
        cantidad: integer;
        precio: real;
    end;

    lista_ventas = ^nodo_venta;

    nodo_venta = record 
        dato: venta;
        sig: lista_ventas;
    end;


    cliente = record
        dni: longint;
        cant_compras: integer;
        monto_total: real;
    end;

    lista_clientes = ^nodo_cliente;

    nodo_cliente = record
        dato: cliente;
        sig: lista_clientes;
    end;



    // funciones y procedimientos

    procedure cargarVentas (var lv: lista_ventas);
    begin
        //se dispone
    end;


    procedure agregarAtras (var pri, ult: lista_clientes; c: cliente);
    var
        nuevo: lista_clientes;

    begin
        new(nuevo);
        nuevo^.dato := c;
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


    procedure recorrerListaVentas (var pri: lista_clientes; lv: lista_ventas);
    var
        cli: cliente;
        ult: lista_clientes;

    begin

        if (lv <> nil) then
        begin
            pri := nil;
            ult := nil;

            while (lv <> nil) do
            begin

                cli.dni := lv^.dato.dni_cliente;
                cli.monto_total := 0;
                cli.cant_compras := 0;

                while ( (lv <> nil) and (lv^.dato.dni_cliente = cli.dni) ) do
                begin
                    cli.cant_compras := cli.cant_compras + 1;
                    cli.monto_total := cli.monto_total + (lv^.dato.cantidad * lv^.dato.precio);

                    lv := lv^.sig;
                end;

                agregarAtras(pri, ult, cli);
            end;
        end else
            writeln('No hay ventas cargadas');

    end;


Var
    l_v: lista_ventas;
    l_c: lista_clientes;

Begin
    l_v := nil;

    cargarVentas(l_v); //se dispone

    recorrerListaVentas(l_c, l_v);

End.
