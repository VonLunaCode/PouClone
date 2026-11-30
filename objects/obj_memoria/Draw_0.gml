/// @desc Minijuego 2: fondo, cartas, marcador y pantalla de victoria
draw_rectangle_color(0, 0, room_width, room_height, make_color_rgb(95, 85, 150), make_color_rgb(95, 85, 150), make_color_rgb(150, 125, 190), make_color_rgb(150, 125, 190), false);

for (var _i = 0; _i < array_length(cartas); _i++) {
    var _c = cartas[_i];
    if (_c.arriba || _c.hecha) {
        draw_sprite_ext(spr_carta_frente, 0, _c.x, _c.y, 1.7, 1.7, 0, _c.hecha ? make_color_rgb(200, 255, 200) : c_white, 1);
        draw_sprite_ext(caras[_c.cara], 0, _c.x, _c.y, 1.1, 1.1, 0, c_white, 1);
    } else {
        draw_sprite_ext(spr_carta_atras, 0, _c.x, _c.y, 1.7, 1.7, 0, c_white, 1);
    }
}

// Pou animando
draw_sprite_ext(spr_pou_emociones, emocion, 620, 190, 0.38, 0.38, 0, c_white, 1);
pou_dibujar_ropa(620, 190, 0.38, 0.38);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(245, 240, 223));
draw_roundrect(20, 20, 200, 90, false);
draw_set_color(c_black);
draw_text_transformed(110, 55, "< Sala", 1.4, 1.4, 0);
draw_set_color(c_white);
draw_text_transformed(360, 55, "Memoria", 1.8, 1.8, 0);
draw_text_transformed(300, 170, "Intentos: " + string(intentos), 1.5, 1.5, 0);
draw_text_transformed(300, 215, "Parejas: " + string(parejas) + " / 6", 1.5, 1.5, 0);

if (gano) {
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_text_transformed(room_width * 0.5, 400, "¡Ganaste!", 2.8, 2.8, 0);
    draw_text_transformed(room_width * 0.5, 490, "Lo lograste en " + string(intentos) + " intentos", 1.6, 1.6, 0);
    draw_text_transformed(room_width * 0.5, 560, nuevo_record ? "¡Nuevo récord!" : "Mejor: " + string(global.mejor_memoria) + " intentos", 1.4, 1.4, 0);
    draw_set_color(make_color_rgb(245, 240, 223));
    draw_roundrect(160, 700, 560, 790, false);
    draw_roundrect(160, 820, 560, 910, false);
    draw_set_color(c_black);
    draw_text_transformed(room_width * 0.5, 745, "Jugar otra vez", 1.6, 1.6, 0);
    draw_text_transformed(room_width * 0.5, 865, "Volver a la sala", 1.6, 1.6, 0);
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
