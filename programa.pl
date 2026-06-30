% cafe(mocca, frio, chico).
% pasteleria(torta, 2, [chocolate, crema]).

% % pedido/4 -> Cliente, Producto, ???, ???
% pedido(kuromi, mocca, frio, chico).
% pedido(kuromi, torta, 2, [chocolate, crema]).
% pedido(keroppi, agua, _, _).
% pedido(cinnamoroll, taza, cinnamoroll, _).

% pedido/2 -> Cliente, Producto
pedido(kuromi, bebida(mocca, frio, chico)).
pedido(kuromi, pasteleria(torta, 2, [chocolate, crema])).

pedido(myMelody, bebida(pinkLatte, caliente, grande)).
pedido(myMelody, pasteleria(torta, 1, [frutilla, crema, cereza, vainilla])).

pedido(cinnamoroll, pasteleria(rolDeCanela, 1, [canela, crema, vainilla])).

pedido(pompompurin, bebida(cafeConLeche, caliente, chico)).

pedido(chococat, pasteleria(torta, 3, [chocolate])).

pedido(badtzMaru, bebida(cafe, caliente, chico)).

pedido(dearDaniel, bebida(matchaLatte, caliente, grande)).
pedido(dearDaniel, pasteleria(torta, 3, [anana, durazno, vainilla])).

pedido(keroppi, vasoDeAgua).

pedido(cinnamoroll, merch(taza, cinnamoroll)).
pedido(dearDaniel, merch(taza, helloKitty)).

% precio/2 -> Producto, Precio

precio(bebida(_, _, chico), 4000).
precio(bebida(_, _, mediano), 6000).
precio(bebida(_, _, grande), 8000).

precio(pasteleria(_, Capas, Sabores), Precio):-
    length(Sabores, CantidadSabores),
    Precio is 2000 * Capas + 800 * CantidadSabores.

precio(agua, 0).

% NOOOOOOOOOOOO
% precio(merch(_, helloKitty), Precio):-
%     Precio is 8000.

precio(merch(_, helloKitty), 8000).
precio(merch(_, kuromi), 8000).

precio(merch(_, Cliente), 6000):-
    cliente(Cliente),
    Cliente \= helloKitty,
    Cliente \= kuromi.

cliente(Personaje):-
    pedido(Personaje, _).

realizaPedidoCaro(Cliente):-
    cliente(Cliente),
    % pedido(Cliente, _), ----> en vez de cliente/1
    forall(pedido(Cliente, Pedido), esCaro(Pedido)).

esCaro(Pedido):-
    precio(Pedido, Precio),
    Precio > 6500.

%%%%%% Puntos que faltaron ver en clase:

% Punto 3

cantidadQueCompro(Cliente, Cantidad):-
    cliente(Cliente),
    findall(Pedido, pedido(Cliente, Pedido), Pedidos),
    length(Pedidos, Cantidad).

% Punto 4

prefiereSinCrema(Cliente):-
    pedido(Cliente, pasteleria(_, _, Sabores)),
    not(member(crema, Sabores)).

% Punto 6

totalGastadoPor(Cliente, Total):-
    cliente(Cliente),
    findall(Precio, (pedido(Cliente, Producto), precio(Producto, Precio)), Precios),
    sumlist(Precios, Total).

gastoMasEnTotal(Cliente):-
    totalGastadoPor(Cliente, Total),
    forall(totalGastadoPor(_, OtroTotal), Total >= OtroTotal).