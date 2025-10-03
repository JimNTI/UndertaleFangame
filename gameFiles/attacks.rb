class Attack
  class Bones
    class Small
      attr_reader :x, :y, :height, :width
      
      def initialize(x, y, speed, direction)
        @image = Gosu::Image.new("../media/image/SmallBone.png")
        @x = x
        @y = y
        @height = 150
        @width = 63
        @speed = speed
        @direction = direction
      end

      def update(player)
          @x += @speed
          if Gosu.distance(@x, @y, player.x, player.y) < 20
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