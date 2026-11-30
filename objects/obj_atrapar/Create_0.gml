/// @desc Minijuego 1: atrapar comida con Pou (evita los CD)
draw_set_font(fnt_ui);
depth = -100;
estado = 0;             // 0 instrucciones, 1 jugando, 2 fin
puntos = 0;
vidas = 3;
tiempo = 0;
duracion = 45 * 60;     // 45 segundos
items = [];
pou_x = room_width * 0.5;
pou_y = 1190;
pou_esc = 0.75;
comidas = [spr_food_apple, spr_food_banana, spr_food_burger, spr_food_cherries, spr_food_donut, spr_food_carrot, spr_food_cheesecake];
spawn_t = 30;
emocion = PouEmocion.Normal;
emocion_t = 0;
nuevo_record = false;
