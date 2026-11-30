/// @desc Decoración de cada cuarto (paredes, piso y muebles), siempre detrás de Pou
var _w = room_width;
var _h = room_height;
var _piso = 700;

switch (room) {
    case rm_sala:
        // pared con franjas de papel tapiz
        draw_set_color(make_color_rgb(238, 222, 190));
        draw_rectangle(0, 0, _w, _piso, false);
        draw_set_color(make_color_rgb(228, 208, 170));
        for (var _i = 0; _i < _w; _i += 120) draw_rectangle(_i, 0, _i + 60, _piso, false);
        // piso de madera y zócalo
        draw_set_color(make_color_rgb(165, 112, 72));
        draw_rectangle(0, _piso, _w, _h, false);
        draw_set_color(make_color_rgb(140, 92, 58));
        for (var _i = 0; _i < 6; _i++) draw_line_width(0, _piso + 40 + _i * 100, _w, _piso + 40 + _i * 100, 3);
        draw_set_color(make_color_rgb(120, 78, 48));
        draw_rectangle(0, _piso - 14, _w, _piso + 8, false);
        // ventana
        draw_rectangle(60, 290, 270, 520, false);
        draw_set_color(make_color_rgb(150, 215, 245));
        draw_rectangle(72, 302, 258, 508, false);
        draw_set_color(c_white);
        draw_rectangle(72, 396, 258, 404, false);
        draw_rectangle(161, 302, 169, 508, false);
        draw_set_color(make_color_rgb(250, 220, 90));
        draw_circle(215, 345, 22, false);
        // cuadro de paisaje
        draw_set_color(make_color_rgb(120, 78, 48));
        draw_rectangle(470, 280, 650, 440, false);
        draw_set_color(make_color_rgb(140, 200, 235));
        draw_rectangle(482, 292, 638, 428, false);
        draw_set_color(make_color_rgb(250, 220, 90));
        draw_circle(600, 325, 18, false);
        draw_set_color(make_color_rgb(70, 130, 80));
        draw_triangle(482, 428, 550, 340, 620, 428, false);
        // tapete
        draw_set_color(make_color_rgb(190, 90, 80));
        draw_ellipse(90, 730, 630, 860, false);
        draw_set_color(make_color_rgb(225, 140, 120));
        draw_ellipse(120, 745, 600, 845, false);
        // mesita con lámpara
        draw_set_color(make_color_rgb(120, 78, 48));
        draw_rectangle(560, 650, 700, 672, false);
        draw_rectangle(575, 672, 590, 745, false);
        draw_rectangle(670, 672, 685, 745, false);
        draw_sprite_ext(spr_lampara_on, 0, 630, 606, 1, 1, 0, c_white, 1);
        break;

    case rm_cocina:
        // pared de azulejos
        draw_set_color(make_color_rgb(250, 244, 225));
        draw_rectangle(0, 0, _w, _piso, false);
        draw_set_color(make_color_rgb(225, 215, 190));
        for (var _x = 0; _x <= _w; _x += 90) draw_line_width(_x, 0, _x, _piso, 2);
        for (var _y = 0; _y <= _piso; _y += 90) draw_line_width(0, _y, _w, _y, 2);
        // piso de damero
        for (var _r = 0; _r < 7; _r++) {
            for (var _c = 0; _c < 8; _c++) {
                var _par = ((_r + _c) mod 2 == 0);
                draw_set_color(_par ? make_color_rgb(226, 160, 140) : make_color_rgb(248, 240, 224));
                draw_rectangle(_c * 90, _piso + _r * 90, _c * 90 + 90, _piso + _r * 90 + 90, false);
            }
        }
        // mesón
        draw_set_color(make_color_rgb(150, 100, 60));
        draw_rectangle(0, 565, 240, _piso, false);
        draw_set_color(make_color_rgb(205, 190, 165));
        draw_rectangle(0, 545, 250, 570, false);
        // estante con comida
        draw_set_color(make_color_rgb(150, 100, 60));
        draw_rectangle(40, 300, 410, 318, false);
        draw_sprite_ext(spr_food_cheesecake, 0, 100, 262, 0.6, 0.6, 0, c_white, 1);
        draw_sprite_ext(spr_food_cherries, 0, 190, 262, 0.6, 0.6, 0, c_white, 1);
        draw_sprite_ext(spr_food_juice, 0, 280, 262, 0.6, 0.6, 0, c_white, 1);
        draw_sprite_ext(spr_food_donut, 0, 360, 262, 0.6, 0.6, 0, c_white, 1);
        // reloj de pared
        draw_set_color(make_color_rgb(90, 60, 40));
        draw_circle(150, 150, 54, false);
        draw_set_color(c_white);
        draw_circle(150, 150, 46, false);
        draw_set_color(c_black);
        draw_line_width(150, 150, 150, 118, 4);
        draw_line_width(150, 150, 176, 160, 4);
        draw_circle(150, 150, 5, false);
        break;

    default: // baño
        // pared y azulejos azules
        draw_set_color(make_color_rgb(170, 220, 235));
        draw_rectangle(0, 0, _w, _piso, false);
        draw_set_color(make_color_rgb(140, 195, 215));
        for (var _x = 0; _x <= _w; _x += 80) draw_line_width(_x, 0, _x, _piso, 2);
        for (var _y = 0; _y <= _piso; _y += 80) draw_line_width(0, _y, _w, _y, 2);
        // piso
        for (var _r = 0; _r < 8; _r++) {
            for (var _c = 0; _c < 8; _c++) {
                var _par = ((_r + _c) mod 2 == 0);
                draw_set_color(_par ? make_color_rgb(235, 245, 250) : make_color_rgb(190, 220, 235));
                draw_rectangle(_c * 90, _piso + _r * 90, _c * 90 + 90, _piso + _r * 90 + 90, false);
            }
        }
        // espejo
        draw_set_color(make_color_rgb(110, 110, 125));
        draw_ellipse(460, 140, 660, 410, false);
        draw_set_color(make_color_rgb(215, 240, 250));
        draw_ellipse(472, 152, 648, 398, false);
        draw_set_color(c_white);
        draw_line_width(520, 230, 560, 190, 8);
        draw_line_width(535, 260, 580, 215, 4);
        // toallero con toalla
        draw_set_color(make_color_rgb(120, 120, 130));
        draw_rectangle(60, 290, 270, 300, false);
        draw_set_color(make_color_rgb(235, 110, 110));
        draw_rectangle(95, 300, 235, 480, false);
        draw_set_color(c_white);
        draw_rectangle(95, 380, 235, 400, false);
        // alfombrilla
        draw_set_color(make_color_rgb(120, 170, 215));
        draw_ellipse(120, 740, 600, 850, false);
        break;
}

draw_set_color(c_white);
draw_set_alpha(1);
