class Box
  attr_reader :top, :left, :bot, :right

  def initialize(x, y, width, height)
    @x = x
    @y = y 
    @width = width
    @height = height
    @color = Gosu::Color::WHITE
  end


  def left
    @x
  end

  def right
    @x + @width
  end

  def top
    @y
  end

  def bot
    @y + @height
  end

  def draw
    Gosu.draw_quad(
      @x, @y, @color,
      @x + @width, @y, @color,
      @x + @width, @y + @height, @color,
      @x, @y + @height, @color,
      0
    )
  end
end


