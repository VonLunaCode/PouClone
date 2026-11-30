/// @desc Puertas de navegación según el cuarto actual
draw_set_font(fnt_ui);
door_scale = 1.3;
hover = -1;

switch (room) {
    case rm_sala:
        room_title = "Sala";
        doors = [
            { label: "Cocina", target: rm_cocina, x: 150, y: 1135 },
            { label: "Baño",   target: rm_bano,   x: 570, y: 1135 }
        ];
        break;
    case rm_cocina:
        room_title = "Cocina";
        doors = [ { label: "Sala", target: rm_sala, x: 150, y: 1135 } ];
        break;
    default:
        room_title = "Baño";
        doors = [ { label: "Sala", target: rm_sala, x: 150, y: 1135 } ];
        break;
}

// Decoración al fondo y elementos propios de cada cuarto
instance_create_depth(0, 0, 50, obj_decor);
if (room == rm_sala) instance_create_depth(0, 0, -100, obj_sala_ui);
if (room == rm_bano) instance_create_depth(0, 0, -100, obj_bano);

// Música de fondo en bucle (sigue sonando al cambiar de cuarto)
if (!audio_is_playing(mus_fondo)) {
    global.musica = audio_play_sound(mus_fondo, 0, true);
    audio_sound_gain(global.musica, 0.3, 0);
}

// La room conserva 720x1280; la ventana de escritorio se ajusta a la pantalla.
if (os_type == os_windows) {
    var _scale = min(0.75, (display_get_height() - 140) / 1280);
    window_set_size(round(720 * _scale), round(1280 * _scale));
    window_center();
}
