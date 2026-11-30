/// @desc Estado global de Pou (ropa y limpieza) y el dibujo de la ropa. Se ejecuta al iniciar el juego.
global.ropa_sombreros = [spr_sombrero_azul, spr_sombrero_bruja, spr_sombrero_negro];
global.ropa_lentes = [spr_lentes_1, spr_lentes_2];
global.pou_sombrero = -1;   // -1 = ninguno
global.pou_lentes = -1;     // -1 = ninguno
global.pou_limpio = false;
global.mejor_atrapar = 0;
global.mejor_memoria = 0;   // menos intentos es mejor; 0 = sin récord

/// @function pou_dibujar_ropa(_x, _y, _sx, _sy)
/// @description Dibuja el sombrero y los lentes de Pou. (_x, _y) son los pies de Pou.
/// @param {Real} _x Posición horizontal de Pou.
/// @param {Real} _y Posición de los pies de Pou.
/// @param {Real} _sx Escala horizontal de Pou.
/// @param {Real} _sy Escala vertical de Pou.
function pou_dibujar_ropa(_x, _y, _sx, _sy) {
    if (global.pou_sombrero >= 0) {
        var _h = global.ropa_sombreros[global.pou_sombrero];
        var _e = 0.85;
        var _cy = _y - (290 + 0.3 * sprite_get_height(_h) * _e) * _sy;
        draw_sprite_ext(_h, 0, _x, _cy, _sx * _e, _sy * _e, 0, c_white, 1);
    }
    if (global.pou_lentes >= 0) {
        draw_sprite_ext(global.ropa_lentes[global.pou_lentes], 0, _x, _y - 230 * _sy, _sx * 0.6, _sy * 0.6, 0, c_white, 1);
    }
}
