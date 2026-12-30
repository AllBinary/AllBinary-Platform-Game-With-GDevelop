# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Scene-local 2D simplex noise for procedural terrain expressions. 
class GDNoise2D
    attr_accessor :permutation, :seed

    def jfields_org_allbinary_game_canvas_GDNoise2D
        @permutation = (Array.new(256, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @seed = 0 unless instance_variable_defined?(:@seed)
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GDNoise2D
        self.setSeed(0)
    end
    

    def seed()
        return @seed
    end
    

    def setSeed(seed)
        @seed = seed
        random = ::Java::Util::Random.new(seed)
        i = 0
        while i < @permutation.length
            j = random.nextInt(((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @permutation[i] = @permutation[j]
            @permutation[j] = i
            i += 1
        end
    end
    

    def contribution(i, j, x, y)
        x = x.to_f
        y = y.to_f
        weight = 0.5 - x * x - y * y
        if weight <= 0.0
            return 0.0
        end
        gradient = (@permutation[(i + @permutation[j & 255]) & 255]).java_rem(X.length)
        square = weight * weight
        return square * square * (x * (X[gradient]).to_f + y * (Y[gradient]).to_f)
    end
    

    def value(x, y)
        x = x.to_f
        y = y.to_f
        skew = (x + y) * SKEW
        i = ((x + skew).floor).java_d2i
        j = ((y + skew).floor).java_d2i
        unskew = ((((((i + j) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * UNSKEW
        a = x - (i).to_f + unskew
        b = y - (j).to_f + unskew
        stepX = (a > b ? 1 : 0)
        stepY = ((((1 - stepX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        far = 2.0 * UNSKEW - 1.0
        total = self.contribution(i, j, a, b) + self.contribution(((((i + stepX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((j + stepY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), a - (stepX).to_f + UNSKEW, b - (stepY).to_f + UNSKEW) + self.contribution(((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((j + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), a + far, b + far)
        return (-1.0).java_max((1.0).java_min(70.0 * total))
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SKEW, (Math.sqrt(3) - 1.0) / 2.0)
            const_set(:UNSKEW, (3.0 - Math.sqrt(3)) / 6.0)
            const_set(:X, [1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0])
            const_set(:Y, [1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1])
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SKEW, :UNSKEW, :X, :Y].include?(name)
            GDNoise2D.java_static_fields
            return GDNoise2D.const_get(name, false) if GDNoise2D.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :Random, "java/util/Random" unless const_defined?(:Random, false); end; end

begin
    GDNoise2D.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

