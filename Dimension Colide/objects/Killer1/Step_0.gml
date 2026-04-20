// velocidade
var vel = 4;
if (keyboard_check(vk_shift)) vel = 8;

// direção (WASD)
var h = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var v = keyboard_check(ord("S")) - keyboard_check(ord("W"));

// se não apertou nada, para aqui
if (h == 0 && v == 0) exit;

// normalizar diagonal
var len = sqrt(h*h + v*v);
h /= len;
v /= len;

// ===== MOVIMENTO COM COLISÃO =====

// eixo X
repeat (abs(h * vel)) {
    if (!place_meeting(x + sign(h), y, Parede1) &&
        !place_meeting(x + sign(h), y, Survival2)) {
        x += sign(h);
    } else {
        break;
    }
}

// eixo Y
repeat (abs(v * vel)) {
    if (!place_meeting(x, y + sign(v), Parede1) &&
        !place_meeting(x, y + sign(v), Survival2)) {
        y += sign(v);
    } else {
        break;
    }
}