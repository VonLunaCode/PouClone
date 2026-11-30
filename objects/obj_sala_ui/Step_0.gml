/// @desc Sala: abrir minijuegos, abrir el armario y equipar o quitar prendas
if (mouse_check_button_pressed(mb_left)) {
    var _mx = mouse_x;
    var _my = mouse_y;

    for (var _i = 0; _i < array_length(juegos); _i++) {
        var _j = juegos[_i];
        if (point_in_rectangle(_mx, _my, _j.x - 60, _j.y - 60, _j.x + 60, _j.y + 60)) {
            audio_play_sound(snd_click, 1, false);
            room_goto(_j.destino);
            exit;
        }
    }

    if (point_in_rectangle(_mx, _my, armario_x - 70, armario_y - 60, armario_x + 70, armario_y + 60)) {
        armario_abierto = !armario_abierto;
        audio_play_sound(snd_click, 1, false);
    } else if (armario_abierto) {
        var _pou = instance_find(obj_pou, 0);
        for (var _i = 0; _i <= array_length(prendas); _i++) {
            var _sx = 110 + _i * 100;
            var _sy = 960;
            if (!point_in_rectangle(_mx, _my, _sx - 50, _sy - 50, _sx + 50, _sy + 50)) continue;
            if (_i == array_length(prendas)) {
                // Quitar toda la ropa
                global.pou_sombrero = -1;
                global.pou_lentes = -1;
                audio_play_sound(snd_click, 1, false);
            } else {
                var _p = prendas[_i];
                if (_p.tipo == 0) {
                    global.pou_sombrero = (global.pou_sombrero == _p.indice) ? -1 : _p.indice;
                } else {
                    global.pou_lentes = (global.pou_lentes == _p.indice) ? -1 : _p.indice;
                }
                audio_play_sound(snd_comprar, 1, false);
                if (_pou != noone) {
                    _pou.reaccionar_emocion(PouEmocion.Feliz, 60);
                    _pou.squash_t = 1;
                }
            }
            break;
        }
    }
}
