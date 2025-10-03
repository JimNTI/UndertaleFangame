require 'gosu'
require_relative '../gameFiles/soul'
require_relative '../gameFiles/attacks'
require_relative '../gameFiles/layout'


class Sans_Fight < Gosu::Window
  SCREEN_WIDTH = 1920
  SCREEN_HEIGHT = 1080
  Box_width = 800
  Box_height = 400

  def initialize
    super SCREEN_WIDTH, SCREEN_HEIGHT, fullscreen: true
    self.caption = "SansBattle"
    @player = Soul.new("../media/image/soul.png", SCREEN_WIDTH/2, SCREEN_HEIGHT/2)
    @box = Box.new(SCREEN_WIDTH/2-Box_width, SCREEN_HEIGHT/2-Box_height, Box_width*2, Box_height*2)
    @attack = Attack::Bones::Small.new(0, SCREEN_HEIGHT/2, 5, "left")
    @font = Gosu::Font.new(30)
    @player_health = 20
  end

    def update
      @player.update(@box)
      if @attack.update(@player)
        @player_health -= 1
      end
    end

    def draw  
    @font.draw_text("HP: #{@player_health}", SCREEN_WIDTH/2, 100, 2, 1.0, 1.0, Gosu::Color::WHITE)
     @box.draw
     @player.draw
     @attack.draw
    end
end

Sans_Fight.new.show