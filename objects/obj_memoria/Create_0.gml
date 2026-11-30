/// @desc Minijuego 2: memoria con cartas (6 parejas)
draw_set_font(fnt_ui);
depth = -100;
caras = [spr_food_apple, spr_food_banana, spr_food_burger, spr_food_cherries, spr_food_donut, spr_food_carrot];
cartas = [];
var _ids = [];
for (var _i = 0; _i < 6; _i++) {
    array_push(_ids, _i);
    array_push(_ids, _i);
}
// Barajar (Fisher-Yates)
for (var _i = array_length(_ids) - 1; _i > 0; _i--) {
    var _j = irandom(_i);
    var _t = _ids[_i];
    _ids[_i] = _ids[_j];
    _ids[_j] = _t;
}
for (var _i = 0; _i < 12; _i++) {
    array_push(cartas, { cara: _ids[_i], arriba: false, hecha: false, x: 130 + (_i mod 3) * 230, y: 350 + (_i div 3) * 210 });
}
primera = -1;
segunda = -1;
espera = 0;
intentos = 0;
parejas = 0;
gano = false;
nuevo_record = false;
emocion = PouEmocion.Normal;
emocion_t = 0;
audio_play_sound(snd_shuffle, 1, false);
