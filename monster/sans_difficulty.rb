require 'gosu'
require_relative '../gameFiles/soul'
require_relative '../gameFiles/attacks'
require_relative '../gameFiles/layout'
require_relative '../gameFiles/healthbar'


class Sans_Fight < Gosu::Window
  SCREEN_WIDTH = 1960
  SCREEN_HEIGHT = 1080
  Box_width = 600
  Box_height = 270

  def initialize
    super SCREEN_WIDTH, SCREEN_HEIGHT, fullscreen: true
    self.caption = "SansBattle"
    @player = Soul.new("../media/image/soul.png", SCREEN_WIDTH/2, SCREEN_HEIGHT/2)
    @box = Box.new(SCREEN_WIDTH/2-Box_width, SCREEN_HEIGHT/2-Box_height+100, Box_width*2, Box_height*2)
    @attacks = []

    @font = Gosu::Font.new(30)
    @player_health = 20
    @max_health = @player_health
    @min_health = 0

    @sequence = 1
    @sequnce_timer = Gosu.milliseconds
    @attack_delay = 400
    @last_attack = Gosu.milliseconds #värde sist gång attackera
    @sequence_done = false
  end

  
    def attack_left_fast
       y_pos = rand(@box.top..@box.bot)
       @attacks << Attack::Bones::Small.new(0, y_pos, 8, "left")
      end

      def attack_left_slow
        y_pos = rand(@box.top..@box.bot)
        @attacks << Attack::Bones::Small.new(-100, y_pos, 4, "left")
      end

      def attack_right
        y_pos = rand(@box.top..@box.bot)
        @attacks << Attack::Bones::Small.new(SCREEN_WIDTH + 100, y_pos, -6, "right")
      end

      def end_sequence
        @sequence_done = true
        @stage_timer = Gosu.milliseconds
        @attack_count = 0
      end

      def sequence1
        @sequence_step ||= 0
        @last_sequence_attack ||= Gosu.milliseconds
        if Gosu.milliseconds - @last_sequence_attack >= 1000
          @attacks << Attack::Bones::Small.new(@box.left, @box.bot-120, 8, "left")
          @sequence_step += 1
          @last_sequence_attack = Gosu.milliseconds
        end

        if @sequence_step >= 5
          @sequence = 2
        end
      end

      def sequence2
        @sequence_step ||= 0
        @last_sequence_attack ||= Gosu.milliseconds
        if Gosu.milliseconds - @last_sequence_attack >= 1000
          @attacks << Attack::Bones::Small.new(@box.right, @box.bot-120, -8, "right")
          @sequence_step += 1
          @last_sequence_attack = Gosu.milliseconds
        end

        if @sequence_step >= 10
          @sequence = 3
        end
      end





    def update
      current_time = Gosu.milliseconds
      @player.update(@box)

      @attacks.each do |atk|
        @player_health -= 0.1 if atk.update(@player)
      end

      if @player_health <= 0
        raise "GAME OVER !!!"
      end

      if @sequence == 1
        sequence1
      elsif @sequence == 2
        sequence2
      else 
        sequence1
      end


      if @sequence_done
        if current_time - @stage_timer > 2000
        @stage += 1
        @sequence_done = false
        end
      end

      @attacks.reject! { |atk| atk.x < -150 || atk.x > SCREEN_WIDTH + 150 }

    end

    def draw  
      @font.draw_text("HP: #{@player_health}", SCREEN_WIDTH/2, 100, 2, 1.0, 1.0, Gosu::Color::WHITE)
      @font.draw_text("Time Survived: #{Gosu.milliseconds/1000}s", SCREEN_WIDTH/2, 200, 2, 1.0, 1.0, Gosu::Color::WHITE)
      draw_healthbar(50, 50, 300, 20,  @min_health, @max_health, @player_health)
      @box.draw
      @player.draw

      @attacks.each do |atk|
        atk.draw
      end

    end


end

Sans_Fight.new.show