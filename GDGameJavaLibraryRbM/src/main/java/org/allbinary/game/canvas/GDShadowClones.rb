# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Per-emitter history in update frames, independent of render frequency. 
class GDShadowClones
    attr_accessor :owner, :clones, :history, :head
    class Pose
        attr_accessor :x, :y, :angle, :scaleX, :scaleY, :animation, :frame

        def jfields_org_allbinary_game_canvas_GDShadowClones_Pose
            @x = 0 unless instance_variable_defined?(:@x)
            @y = 0 unless instance_variable_defined?(:@y)
            @angle = 0 unless instance_variable_defined?(:@angle)
            @scaleX = 0.0 unless instance_variable_defined?(:@scaleX)
            @scaleY = 0.0 unless instance_variable_defined?(:@scaleY)
            @animation = 0 unless instance_variable_defined?(:@animation)
            @frame = 0 unless instance_variable_defined?(:@frame)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDShadowClones_Pose
        end
        

        def read(owner)
            anyType = owner.gdObject
            @x = anyType.X()
            @y = anyType.Y()
            @angle = ((((anyType.Angle()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768)
            @scaleX = anyType.scaleX
            @scaleY = anyType.scaleY
            @animation = anyType.animation
            @frame = owner.getIndexedAnimationInterface().getFrame()
        end
    end

    def jfields_org_allbinary_game_canvas_GDShadowClones
        @owner = nil unless instance_variable_defined?(:@owner)
        @clones = ::Java::Util::ArrayList.new()
        @history = ::Java::Util::ArrayList.new()
        @head = 0 unless instance_variable_defined?(:@head)
    end
    

    def initialize(owner)
        jfields_org_allbinary_game_canvas_GDShadowClones
        @owner = owner
    end
    

    # throws Exception
    def trim(count)
        while @clones.size() > count
            clone = @clones.remove(((((@clones.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @owner.linkedGDGameLayerList.remove(clone)
            clone.linkedGDGameLayerList.remove(@owner)
            if !(clone.isDestroyed())
                clone.setDestroyed(true)
            end
        end
    end
    

    # throws Exception
    def expired()
        if !(@owner.isDestroyed())
            return false
        end
        self.trim(0)
        return true
    end
    

    def self.scale(value, end_, ratio, copyScale, copyFlip)
        value = value.to_f
        end_ = end_.to_f
        ratio = ratio.to_f
        magnitude = (end_ != 1.0 ? (value).abs * (1.0 - ratio) + end_ * ratio : (copyScale ? (value).abs : 1))
        return ((copyFlip && value < 0.0 ? -magnitude : magnitude))
    end
    

    # throws Exception
    def animate(state, factory, count, gap, start, end_, targetScale, scaleX, scaleY, angle, animation, frame, horizontal, vertical)
        start = start.to_f
        end_ = end_.to_f
        targetScale = targetScale.to_f
        if count < 0 || gap < 0 || ((jw = (count * [gap, 1].max)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) >= 2147483647
            raise ::Java::Lang::IllegalArgumentException.new("Invalid shadow history size")
        end
        source = @owner.gdObject
        size = ((((count * gap + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @history.size() != size
            @history.clear()
            @head = 0
            i = 0
            while i < size
                initial = Pose.new()
                initial.read(@owner)
                @history.add(initial)
                i += 1
            end
        end
        @history.get(@head).read(@owner)
        self.trim(count)
        lastOpacity = (end_).java_max((start - end_) / ((((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f)
        lastScale = (targetScale).java_max(1.0 / ((((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f)
        i = 0
        while i < count
            pose = @history.get(((((((@head + size - (i + 1) * gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(size))
            if @clones.size() == i || @clones.get(i).isDestroyed()
                next_ = factory.create(state, pose.x, pose.y, source.gdLayerName)
                if @clones.size() == i
                    @clones.add(next_)
                else
                    @owner.linkedGDGameLayerList.remove(@clones.set(i, next_))
                end
                @owner.linkedGDGameLayerList.add(next_)
                next_.linkedGDGameLayerList.add(@owner)
                next_.gdObject.zOrder = source.zOrder - 1
                next_.moveDXYZ(0, 0, next_.gdObject.zOrder - next_.getZP())
                state.updateDepth(next_)
            end
            clone = @clones.get(i)
            anyType = clone.gdObject
            ratio = ((i).to_f + 1.0) / (count).to_f
            clone.setPosition(pose.x, pose.y, anyType.zOrder)
            anyType.opacity = ((source.opacity * (start * (1.0 - ratio) + lastOpacity * ratio))).to_f
            anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal)
            anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical)
            if angle
                anyType.setAngle(pose.angle, clone)
            end
            if animation && anyType.setAnimationByIndex(pose.animation)
                clone.resetAnimation()
            end
            if frame
                clone.pauseAnimation()
                clone.changeFrame(pose.frame)
            end
            clone.updateGDObject(0)
            i += 1
        end
        @head = ((((((@head + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(size)
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDExtensionObjectList, "org/allbinary/game/canvas/GDExtensionObjectList" unless const_defined?(:GDExtensionObjectList, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

