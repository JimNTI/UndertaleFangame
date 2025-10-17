def draw_healthbar(x, y, width, height, min_hp, max_hp, current_hp)
  Gosu.draw_rect(x, y, width, height, Gosu::Color::RED, z = 10)
  draw_current_hp = (current_hp.to_f / max_hp) * width
  Gosu.draw_rect(x, y, draw_current_hp, height, Gosu::Color::GREEN, z = 11)
end