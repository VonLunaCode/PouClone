/// @desc Minijuego 1: fondo, objetos, Pou, marcador y pantallas de inicio y fin
draw_rectangle_color(0, 0, room_width, room_height, make_color_rgb(120, 195, 245), make_color_rgb(120, 195, 245), make_color_rgb(215, 240, 255), make_color_rgb(215, 240, 255), false);
draw_set_color(c_white);
draw_circle(140, 300, 50, false); draw_circle(200, 285, 62, false); draw_circle(265, 305, 46, false);
draw_circle(520, 520, 44, false); draw_circle(575, 505, 56, false); draw_circle(630, 525, 40, false);
draw_set_color(make_color_rgb(110, 175, 90));
draw_rectangle(0, pou_y - 5, room_width, room_height, false);

for (var _i = 0; _i < array_length(items); _i++) {
    var _it = items[_i];
    draw_sprite_ext(_it.icono, 0, _it.x, _it.y, 0.9, 0.9, _it.rot, c_white, 1);
}

draw_sprite_ext(spr_pou_emociones, emocion, pou_x, pou_y, pou_esc, pou_esc, 0, c_white, 1);
pou_dibujar_ropa(pou_x, pou_y, pou_esc, pou_esc);

// Botón volver
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(245, 240, 223));
draw_roundrect(20, 20, 200, 90, false);
draw_set_color(c_black);
draw_text_transformed(110, 55, "< Sala", 1.4, 1.4, 0);

// Marcador
draw_text_transformed(room_width * 0.5 + 60, 55, "Puntos: " + string(puntos), 1.8, 1.8, 0);
draw_set_color(make_color_rgb(225, 60, 70));
for (var _i = 0; _i < vidas; _i++) draw_circle(250 + _i * 50, 125, 18, false);
draw_set_color(make_color_rgb(60, 60, 60));
draw_rectangle(330, 110, 690, 140, false);
draw_set_color(make_color_rgb(250, 200, 60));
draw_rectangle(330, 110, 330 + 360 * (1 - tiempo / duracion), 140, false);

if (estado != 1) {
    draw_set_alpha(0.65);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    if (estado == 0) {
        draw_text_transformed(room_width * 0.5, 430, "Atrapa la comida", 2.4, 2.4, 0);
        draw_text_transformed(room_width * 0.5, 520, "Mueve a Pou con el mouse o el dedo", 1.3, 1.3, 0);
        draw_text_transformed(room_width * 0.5, 580, "¡Evita los CD! Tienes 3 vidas", 1.3, 1.3, 0);
        draw_text_transformed(room_width * 0.5, 700, "Toca para empezar", 1.8, 1.8, 0);
    } else {
        draw_text_transformed(room_width * 0.5, 400, "¡Fin del juego!", 2.6, 2.6, 0);
        draw_text_transformed(room_width * 0.5, 490, "Puntos: " + string(puntos), 2, 2, 0);
        draw_text_transformed(room_width * 0.5, 560, nuevo_record ? "¡Nuevo récord!" : "Récord: " + string(global.mejor_atrapar), 1.5, 1.5, 0);
        draw_set_color(make_color_rgb(245, 240, 223));
        draw_roundrect(160, 700, 560, 790, false);
        draw_roundrect(160, 820, 560, 910, false);
        draw_set_color(c_black);
        draw_text_transformed(room_width * 0.5, 745, "Jugar otra vez", 1.6, 1.6, 0);
        draw_text_transformed(room_width * 0.5, 865, "Volver a la sala", 1.6, 1.6, 0);
    }
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
