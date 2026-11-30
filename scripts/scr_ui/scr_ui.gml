/// @function ui_texto(_x, _y, _texto, _escala, _color)
/// @description Dibuja texto con contorno oscuro para que se lea sobre cualquier fondo.
/// @param {Real} _x Posición horizontal.
/// @param {Real} _y Posición vertical.
/// @param {String} _texto Texto a dibujar.
/// @param {Real} _escala Escala del texto.
/// @param {Constant.Color} _color Color del relleno.
function ui_texto(_x, _y, _texto, _escala = 1, _color = c_white) {
    var _o = 2 * max(1, _escala * 0.6);
    draw_set_color(c_black);
    draw_text_transformed(_x - _o, _y - _o, _texto, _escala, _escala, 0);
    draw_text_transformed(_x + _o, _y - _o, _texto, _escala, _escala, 0);
    draw_text_transformed(_x - _o, _y + _o, _texto, _escala, _escala, 0);
    draw_text_transformed(_x + _o, _y + _o, _texto, _escala, _escala, 0);
    draw_set_color(_color);
    draw_text_transformed(_x, _y, _texto, _escala, _escala, 0);
}
