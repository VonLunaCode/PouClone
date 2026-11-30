/// @desc Minijuego 1: mover a Pou con el mouse o el dedo, atrapar comida
var _mx = mouse_x;
var _my = mouse_y;
var _clic = mouse_check_button_pressed(mb_left);

// Botón para volver a la sala (siempre disponible)
if (_clic && point_in_rectangle(_mx, _my, 20, 20, 200, 90)) {
    audio_play_sound(snd_click, 1, false);
    room_goto(rm_sala);
    exit;
}

if (estado == 0) {
    if (_clic) {
        estado = 1;
        audio_play_sound(snd_click, 1, false);
    }
    exit;
}

if (estado == 2) {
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

// Jugando
tiempo++;
pou_x = clamp(lerp(pou_x, _mx, 0.35), 100, room_width - 100);

if (emocion_t > 0) {
    emocion_t--;
    if (emocion_t == 0) emocion = PouEmocion.Normal;
}

// Aparición de objetos: cada vez más rápido
spawn_t--;
if (spawn_t <= 0) {
    spawn_t = max(16, 45 - tiempo div 80);
    var _malo = (random(1) < 0.2);
    array_push(items, {
        x: random_range(70, room_width - 70),
        y: -60,
        vy: random_range(6, 9) + tiempo / 700,
        malo: _malo,
        icono: _malo ? spr_game_cd : comidas[irandom(array_length(comidas) - 1)],
        rot: 0
    });
}

// Movimiento y captura
for (var _i = array_length(items) - 1; _i >= 0; _i--) {
    var _it = items[_i];
    _it.y += _it.vy;
    _it.rot += _it.malo ? 6 : 2;
    var _atrapado = (_it.y > pou_y - 250 && _it.y < pou_y - 40 && abs(_it.x - pou_x) < 120);
    if (_atrapado) {
        if (_it.malo) {
            vidas--;
            emocion = PouEmocion.Serio;
            emocion_t = 40;
            audio_play_sound(snd_golpe_pared, 1, false);
        } else {
            puntos++;
            emocion = PouEmocion.Feliz;
            emocion_t = 20;
            audio_play_sound(snd_comer, 1, false);
        }
        array_delete(items, _i, 1);
    } else if (_it.y > room_height + 60) {
        array_delete(items, _i, 1);
    }
}

// Fin: se acabaron las vidas o el tiempo
if (vidas <= 0 || tiempo >= duracion) {
    estado = 2;
    if (puntos > global.mejor_atrapar) {
        global.mejor_atrapar = puntos;
        nuevo_record = true;
    }
    audio_play_sound(nuevo_record ? snd_acierto : snd_gameover, 1, false);
}
