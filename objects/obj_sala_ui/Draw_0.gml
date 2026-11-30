/// @desc Sala: botones de minijuegos, botón de armario y panel de ropa
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

for (var _i = 0; _i < array_length(juegos); _i++) {
    var _j = juegos[_i];
    draw_set_color(make_color_rgb(245, 240, 223));
    draw_roundrect(_j.x - 60, _j.y - 60, _j.x + 60, _j.y + 60, false);
    draw_sprite_ext(_j.icono, 0, _j.x, _j.y - 10, 0.85, 0.85, 0, c_white, 1);
    draw_set_color(c_black);
    draw_text_transformed(_j.x, _j.y + 42, _j.etiqueta, 1.1, 1.1, 0);
}

draw_set_color(make_color_rgb(245, 240, 223));
draw_roundrect(armario_x - 70, armario_y - 60, armario_x + 70, armario_y + 60, false);
draw_sprite_ext(spr_sombrero_azul, 0, armario_x, armario_y - 10, 0.4, 0.4, 0, c_white, 1);
draw_set_color(c_black);
draw_text_transformed(armario_x, armario_y + 42, "Armario", 1.1, 1.1, 0);

if (armario_abierto) {
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_roundrect(30, 870, 690, 1050, false);
    draw_set_alpha(1);
    for (var _i = 0; _i < array_length(prendas); _i++) {
        var _p = prendas[_i];
        var _sx = 110 + _i * 100;
        var _sy = 960;
        var _puesta = (_p.tipo == 0) ? (global.pou_sombrero == _p.indice) : (global.pou_lentes == _p.indice);
        draw_set_color(_puesta ? make_color_rgb(75, 150, 80) : make_color_rgb(245, 240, 223));
        draw_roundrect(_sx - 46, _sy - 46, _sx + 46, _sy + 46, false);
        var _e = 80 / max(sprite_get_width(_p.icono), sprite_get_height(_p.icono));
        draw_sprite_ext(_p.icono, 0, _sx, _sy, _e, _e, 0, c_white, 1);
    }
    var _qx = 110 + array_length(prendas) * 100;
    draw_set_color(make_color_rgb(245, 240, 223));
    draw_roundrect(_qx - 46, 960 - 46, _qx + 46, 960 + 46, false);
    draw_set_color(c_black);
    draw_text_transformed(_qx, 960, "Quitar", 1.1, 1.1, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
