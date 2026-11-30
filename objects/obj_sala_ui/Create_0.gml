/// @desc Sala: botones de minijuegos y armario de ropa
depth = -100;
armario_abierto = false;
armario_x = 610;
armario_y = 200;
juegos = [
    { etiqueta: "Atrapar", icono: spr_game_avion,  destino: rm_juego_atrapar, x: 110, y: 200 },
    { etiqueta: "Memoria", icono: spr_carta_atras, destino: rm_juego_memoria, x: 250, y: 200 }
];
prendas = [
    { tipo: 0, indice: 0, icono: spr_sombrero_azul },
    { tipo: 0, indice: 1, icono: spr_sombrero_bruja },
    { tipo: 0, indice: 2, icono: spr_sombrero_negro },
    { tipo: 1, indice: 0, icono: spr_lentes_1 },
    { tipo: 1, indice: 1, icono: spr_lentes_2 }
];
