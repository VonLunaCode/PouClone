/// @desc Minijuego 2: voltear cartas y encontrar las parejas
var _mx = mouse_x;
var _my = mouse_y;
var _clic = mouse_check_button_pressed(mb_left);

if (emocion_t > 0) {
    emocion_t--;
    if (emocion_t == 0) emocion = PouEmocion.Normal;
}

if (_clic && point_in_rectangle(_mx, _my, 20, 20, 200, 90)) {
    audio_play_sound(snd_click, 1, false);
    room_goto(rm_sala);
    exit;
}

if (gano) {
    if (_clic) {
        if (point_in_rectangle(_mx, _my, 160, 700, 560, 790)) {
            audio_play_sound(snd_click, 1, false);
            room_restart();
        } else if (point_in_rectangle(_mx, _my, 160, 820, 560, 910)) {
            audio_play_sound(snd_click, 1, false);
            room_goto(rm_sala);
        }
    }
    exit;
}

// Si hay dos cartas distintas volteadas, se ocultan tras una breve espera
if (espera > 0) {
    espera--;
    if (espera == 0) {
        cartas[primera].arriba = false;
        cartas[segunda].arriba = false;
        primera = -1;
        segunda = -1;
    }
    exit;
}

if (_clic) {
    for (var _i = 0; _i < array_length(cartas); _i++) {
        var _c = cartas[_i];
        if (_c.hecha || _c.arriba) continue;
        if (!point_in_rectangle(_mx, _my, _c.x - 85, _c.y - 85, _c.x + 85, _c.y + 85)) continue;

        _c.arriba = true;
        audio_play_sound(snd_click, 1, false);
        if (primera < 0) {
            primera = _i;
        } else {
            segunda = _i;
            intentos++;
            if (cartas[primera].cara == cartas[segunda].cara) {
                cartas[primera].hecha = true;
                cartas[segunda].hecha = true;
                primera = -1;
                segunda = -1;
                parejas++;
                emocion = PouEmocion.Feliz;
                emocion_t = 60;
                audio_play_sound(snd_match, 1, false);
                if (parejas >= 6) {
                    gano = true;
                    if (global.mejor_memoria == 0 || intentos < global.mejor_memoria) {
                        global.mejor_memoria = intentos;
                        nuevo_record = true;
                    }
                    audio_play_sound(snd_acierto, 1, false);
                }
            } else {
                espera = 45;
                emocion = PouEmocion.Serio;
                emocion_t = 45;
                audio_play_sound(snd_aviso, 1, false);
            }
        }
        break;
    }
}
