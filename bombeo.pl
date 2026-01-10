% ===== SISTEMA DE BOMBEO INTELIGENTE =====

% Hechos iniciales (estado del sistema)
nivel_cisterna(medio).
nivel_tanque(tk1, bajo).
nivel_tanque(tk2, medio).
suministro_electrico(si).
estado_bomba(apagada).

% Reglas de control principal
controlar_bomba(Accion) :-
    nivel_cisterna(Cisterna),
    nivel_tanque(tk1, Tk1),
    nivel_tanque(tk2, Tk2),
    suministro_electrico(Electricidad),
    decidir_accion(Cisterna, Tk1, Tk2, Electricidad, Accion).

% Regla 1: Emergencia - cisterna vacía
decidir_accion(vacio, _, _, _, apagar) :- !.

% Regla 2: Ambos tanques llenos
decidir_accion(_, lleno, lleno, _, apagar) :- !.

% Regla 3: Condiciones para encender
decidir_accion(Cisterna, Tk1, Tk2, si, encender) :-
    Cisterna \= vacio,
    (Tk1 = bajo; Tk2 = bajo; Tk1 = medio; Tk2 = medio),
    not((Tk1 = lleno, Tk2 = lleno)).

% Regla 4: Apagar por defecto
decidir_accion(_, _, _, _, apagar).

% Monitoreo de seguridad
verificar_seguridad :-
    nivel_cisterna(C),
    (C = vacio -> write('ALERTA: Cisterna vacia - '), fail; true),
    nivel_tanque(tk1, T1),
    nivel_tanque(tk2, T2),
    (T1 = lleno, T2 = lleno -> write('ALERTA: Ambos tanques llenos - '), fail; true).

% Consulta completa del sistema
operacion_sistema :-
    write('=== ESTADO DEL SISTEMA ==='), nl,
    nivel_cisterna(C), write('Cisterna: '), write(C), nl,
    nivel_tanque(tk1, T1), write('Tanque 1: '), write(T1), nl,
    nivel_tanque(tk2, T2), write('Tanque 2: '), write(T2), nl,
    (verificar_seguridad -> write('Sistema seguro'), nl; write('Sistema NO seguro'), nl),
    controlar_bomba(A), write('Accion bomba: '), write(A), nl.