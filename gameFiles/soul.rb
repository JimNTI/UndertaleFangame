class Soul
  attr_reader :x, :y, :width, :height

  def initialize(image, x, y)
    @image = Gosu::Image.new(image)
    @x = x
    @y = y
    @width = @image.width
    @height = @image.height
    @speed = 10

    @velocity = 0
    @gravity = 0.5
    @jump_strength = -15
    @on_ground = false #applies only jump on ground

    @mode = :normal #default mode
    @mode_key_last = false
  end

  def update(box)
    mode_pressed = Gosu.button_down?(Gosu::KB_G)
    if mode_pressed && !@mode_key_last
      @mode = (@mode == :normal ? :gravity : :normal)
    end
    @mode_key_last = mode_pressed

    #different moves
    case @mode
    when :normal

      @y -= @speed if Gosu.button_down?(Gosu::KB_W) && @y >= box.top
      @x -= @speed if Gosu.button_down?(Gosu::KB_A) && @x >= box.left
      @y += @speed if Gosu.button_down?(Gosu::KB_S) && (@y + @height) <= box.bot
      @x += @speed if Gosu.button_down?(Gosu::KB_D) && (@x + @width) <= box.right

    when :gravity
      @x -= @speed if Gosu.button_down?(Gosu::KB_A) && @x >= box.left
      @x += @speed if Gosu.button_down?(Gosu::KB_D) && (@x + @width) <= box.right


      if Gosu.button_down?(Gosu::KB_W) && @on_ground
        @velocity = @jump_strength
        @on_ground = false
      end

      #apply gravity
      activate_gravity(box, "down")
    end
  end

  def activate_gravity(box, direction)
    @velocity += @gravity

    if direction == "down"
      @y += @velocity

      #floor collision
      if (@y + @height) >= box.bot
        @y = box.bot - @height
        @velocity = 0
        @on_ground = true
      else
        @on_ground = false
      end
    end

    if direction == "right"
      @x += @velocity

      #floor collision
      if (@x + @width) >= box.right
        @x = box.right - @width
        @velocity = 0
        @on_ground = true
      else
        @on_ground = false
      end
    end
  end

  def draw
    @image.draw(@x, @y)
  end
end
