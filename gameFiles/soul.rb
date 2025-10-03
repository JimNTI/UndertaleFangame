
  
  class Soul
    attr_reader :x, :y;

    def initialize(image, x, y)
      @image = Gosu::Image.new(image)
      @x = x
      @y = y
      @speed = 10
    end

    def update(box)
      if Gosu::button_down?(Gosu::KB_W) && @y >= box.top
        @y -= @speed
      end
      if Gosu.button_down?(Gosu::KB_A) && @x >= box.left
        @x -= @speed
      end
      if Gosu.button_down?(Gosu::KB_S) && @y <= box.bot
        @y += @speed
      end
      if Gosu.button_down?(Gosu::KB_D) && @x <= box.right
        @x += @speed
      end
    end

    def draw  
      @image.draw(@x, @y)
    end
end