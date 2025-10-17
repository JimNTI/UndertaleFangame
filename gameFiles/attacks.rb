class Attack
  class Bones
    class Small
      attr_reader :x, :y, :height, :width
      
      def initialize(x, y, speed, direction)
        @image = Gosu::Image.new("../media/image/SmallBone.png")
        @damage_sound = Gosu::Sample.new("../media/sound/damage.mp3")
        @x = x
        @y = y
        @height = 150
        @width = 63
        @speed = speed
        @direction = direction
      end


      def collides_with?(player)
        @x < player.x + player.width &&
        @x + @width > player.x &&
        @y < player.y + player.height &&
        @y + @height > player.y
      end

      def update(player)
          @x += @speed
          if collides_with?(player)
            @damage_sound.play
            return true

          else false
          end
      end

      def draw  
          @image.draw(@x, @y)
      end

    
    end
  end
end