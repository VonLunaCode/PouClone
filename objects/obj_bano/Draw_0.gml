/// @desc Baño: herramientas, burbujas, agua y mensajes
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Herramientas en su sitio (tenues mientras se usan)
draw_sprite_ext(spr_jabon, 0, jabon_x, jabon_y, 1.6, 1.6, 0, c_white, (herramienta == 0) ? 0.3 : 1);
draw_sprite_ext(spr_ducha, 0, ducha_x, ducha_y, 2, 2, 0, c_white, (herramienta == 1) ? 0.3 : 1);
draw_set_color(c_black);
draw_text_transformed(jabon_x, jabon_y + 90, "Jabón", 1.3, 1.3, 0);
draw_text_transformed(ducha_x, ducha_y + 110, "Ducha", 1.3, 1.3, 0);

// Burbujas sobre Pou
for (var _i = 0; _i < array_length(burbujas); _i++) {
    var _b = burbujas[_i];
    draw_sprite_ext(spr_burbujas, 0, _b.x, _b.y, _b.s * 1.3, _b.s * 1.3, 0, c_white, _b.a);
}

// Agua de la ducha
draw_set_color(make_color_rgb(90, 170, 240));
for (var _i = 0; _i < array_length(gotas); _i++) {
    var _g = gotas[_i];
    draw_line_width(_g.x, _g.y, _g.x, _g.y - 24, 4);
}

// Herramienta que se está arrastrando
if (herramienta == 0) draw_sprite_ext(spr_jabon, 0, mouse_x, mouse_y, 1.4, 1.4, 0, c_white, 1);
if (herramienta == 1) draw_sprite_ext(spr_ducha, 0, mouse_x, mouse_y - 20, 2, 2, 0, c_white, 1);

// Instrucciones y mensaje
draw_set_color(c_black);
if (limpio_t > 0) {
    draw_text_transformed(room_width * 0.5, 130, "¡Pou quedó limpio!", 2.2, 2.2, 0);
} else if (enjabonado) {
    draw_text_transformed(room_width * 0.5, 1045, "Ahora arrastra la ducha sobre Pou", 1.2, 1.2, 0);
} else {
    draw_text_transformed(room_width * 0.5, 1045, "Arrastra el jabón sobre Pou y frota", 1.2, 1.2, 0);
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
