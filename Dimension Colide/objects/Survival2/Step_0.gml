// velocidade
var vel = 4;
if (keyboard_check(vk_shift)) vel = 8;

// direção (setinhas)
var h = keyboard_check(vk_right) - keyboard_check(vk_left);
var v = keyboard_check(vk_down) - keyboard_check(vk_up);

// se não apertou nada, não move
if (h == 0 && v == 0) exit;

// normalizar diagonal
var len = sqrt(h*h + v*v);
h /= len;
v /= len;

// ===== COLISÃO =====

// eixo X
repeat (abs(h * vel)) {
    if (!place_meeting(x + sign(h), y, Parede1) &&
        !place_meeting(x + sign(h), y, Killer1)) {
        x += sign(h);
    } else {
        break;
    }
}

// eixo Y
repeat (abs(v * vel)) {
    if (!place_meeting(x, y + sign(v), Parede1) &&
        !place_meeting(x, y + sign(v), Killer1)) {
        y += sign(v);
    } else {
        break;
    }
}