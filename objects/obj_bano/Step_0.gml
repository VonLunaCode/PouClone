/// @desc Baño: frotar con el jabón crea burbujas; la ducha las quita
var _mx = mouse_x;
var _my = mouse_y;

if (mouse_check_button_pressed(mb_left)) {
    if (point_in_rectangle(_mx, _my, jabon_x - 90, jabon_y - 70, jabon_x + 90, jabon_y + 70)) {
        herramienta = 0;
        audio_play_sound(snd_click, 1, false);
    } else if (point_in_rectangle(_mx, _my, ducha_x - 70, ducha_y - 100, ducha_x + 70, ducha_y + 100)) {
        herramienta = 1;
        audio_play_sound(snd_pou_beber, 1, false);
    }
    ult_x = _mx;
    ult_y = _my;
}

var _pou = instance_find(obj_pou, 0);

if (herramienta >= 0) {
    if (mouse_check_button(mb_left)) {
        var _mov = point_distance(_mx, _my, ult_x, ult_y);
        var _sobre = false;
        if (_pou != noone) {
            _sobre = point_in_rectangle(_mx, _my,
                _pou.x - 190 * _pou.base_scale, _pou.y - 302 * _pou.base_scale,
                _pou.x + 190 * _pou.base_scale, _pou.y);
        }

        if (herramienta == 0 && _sobre) {
            frotado += _mov;
            if (frotado >= 45) {
                frotado = 0;
                array_push(burbujas, { x: _mx + random_range(-30, 30), y: _my + random_range(-30, 30), s: random_range(0.6, 1.1), a: 1 });
                if (array_length(burbujas) > 60) array_delete(burbujas, 0, 1);
                if (array_length(burbujas) mod 3 == 0) audio_play_sound(snd_pocion, 1, false);
                global.pou_limpio = false;
                if (array_length(burbujas) >= 20) enjabonado = true;
                if (_pou != noone && _pou.emocion_temp_t <= 0) _pou.reaccionar_emocion(PouEmocion.Feliz, 20);
            }
        }

        if (herramienta == 1) {
            repeat (2) {
                array_push(gotas, { x: _mx + random_range(-35, 35), y: _my + 70, vy: random_range(12, 18) });
            }
            for (var _i = array_length(burbujas) - 1; _i >= 0; _i--) {
                var _b = burbujas[_i];
                if (abs(_b.x - _mx) < 100 && _b.y > _my) {
                    _b.a -= 0.06;
                    if (_b.a <= 0) array_delete(burbujas, _i, 1);
                }
            }
        }
        ult_x = _mx;
        ult_y = _my;
    } else {
        herramienta = -1;
    }
}

// Gotas de agua cayendo
for (var _i = array_length(gotas) - 1; _i >= 0; _i--) {
    var _g = gotas[_i];
    _g.y += _g.vy;
    if (_g.y > room_height) array_delete(gotas, _i, 1);
}

// Pou queda limpio al enjuagar todo el jabón
if (enjabonado && array_length(burbujas) == 0) {
    enjabonado = false;
    global.pou_limpio = true;
    limpio_t = 180;
    audio_play_sound(snd_acierto, 1, false);
    if (_pou != noone) {
        _pou.reaccionar_emocion(PouEmocion.Feliz, 180);
        _pou.squash_t = 1;
        _pou.jump_vy = -9;
    }
}
limpio_t = max(0, limpio_t - 1);
