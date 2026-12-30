# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

class GDUtil
    attr_accessor :commonSeps, :smallIntegerSingletonFactory, :randomFactory, :gameGlobalsFactory, :gameTickDisplayInfoSingleton, :globalsGameTickTimeDelayHelper, :adaptResolution, :resizeMode, :resolutionWidth, :resolutionHeight, :currentSceneName, :fStringMaker

    def jfields_org_allbinary_game_layout_GDUtil
        @commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @randomFactory = ::Org::Allbinary::Game::Rand::MyRandomFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @globalsGameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelper.new((::Time.now.to_f * 1000).to_i)
        @adaptResolution = false unless instance_variable_defined?(:@adaptResolution)
        @resizeMode = ""
        @resolutionWidth = 0 unless instance_variable_defined?(:@resolutionWidth)
        @resolutionHeight = 0 unless instance_variable_defined?(:@resolutionHeight)
        @currentSceneName = ""
        @fStringMaker = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
    end

    def initialize
        jfields_org_allbinary_game_layout_GDUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_GDUtil_instance
    end
    

    def TimeDelta()
        return @globalsGameTickTimeDelayHelper.timeDelta * 0.001
    end
    

    def setAdaptResolution(enabled, projectWidth, projectHeight)
        if enabled && @resolutionWidth == 0
            self.setResolution(projectWidth, projectHeight)
        end
        @adaptResolution = enabled
    end
    

    def setResizeMode(mode)
        @resizeMode = mode
    end
    

    def mouseInsideCanvas()
        x = self.MouseX()
        y = self.MouseY()
        return x >= 0 && y >= 0 && x < self.ScreenWidth() && y < @gameTickDisplayInfoSingleton.getLastHeight()
    end
    

    def setResolution(width, height)
        if width > 0 && height > 0
            @resolutionWidth = width
            @resolutionHeight = height
        end
    end
    

    def resetResolution()
        @adaptResolution = false
        @resizeMode = ""
        @resolutionWidth = 0
        @resolutionHeight = 0
    end
    

    def ScreenWidth()
        return @gameTickDisplayInfoSingleton.getLastWidth()
    end
    

    def setCurrentSceneName(name)
        @currentSceneName = name
    end
    

    def CurrentSceneName()
        return @currentSceneName
    end
    

    def SceneWindowWidth()
        physical = @gameTickDisplayInfoSingleton.getLastWidth()
        other = @gameTickDisplayInfoSingleton.getLastHeight()
        if @adaptResolution && @resolutionHeight > 0 && physical > 0 && other > 0 && (("adaptWidth" == @resizeMode) || (("scaleOuter" == @resizeMode) && ((jw = (physical * @resolutionHeight)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) > ((jw = (other * @resolutionWidth)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)))
            return ((((((((jw = (@resolutionHeight * physical)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).java_div(other))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return (@resolutionWidth > 0 ? @resolutionWidth : physical)
    end
    

    def getWindowHeightScale(designHeight)
        height = @gameTickDisplayInfoSingleton.getLastHeight()
        return (height > 0 ? ((height).to_f) / (designHeight).to_f : 1.0)
    end
    

    def SceneWindowHeight()
        physical = @gameTickDisplayInfoSingleton.getLastHeight()
        other = @gameTickDisplayInfoSingleton.getLastWidth()
        if @adaptResolution && @resolutionWidth > 0 && physical > 0 && other > 0 && (("adaptHeight" == @resizeMode) || (("scaleOuter" == @resizeMode) && ((jw = (physical * @resolutionWidth)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) > ((jw = (other * @resolutionHeight)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)))
            return ((((((((jw = (@resolutionWidth * physical)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).java_div(other))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return (@resolutionHeight > 0 ? @resolutionHeight : physical)
    end
    

    def createTint(argb)
        return ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().createInstanceA(argb & (0xff000000 - 0x100000000), argb & 0xffffff)
    end
    

    def RandomInRange(a, b)
        return [a, b].min + self.Random((((((b - a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs)
    end
    

    def CameraBorderLeft_j0()
        return ((((self.CameraX("", 0) - (self.SceneWindowWidth()).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def CameraBorderLeft_j1(layer)
        return self.CameraBorderLeft(layer, 0)
    end
    

    def CameraBorderTop_j1(layer)
        return self.CameraBorderTop(layer, 0)
    end
    

    def CameraBorderBottom_j1(layer)
        return self.CameraBorderBottom(layer, 0)
    end
    

    def CameraZoom(layer, camera)
        return (::Org::Allbinary::Game::Canvas::GDSceneGlobals.hasCurrent() ? ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0)
    end
    

    def CameraBorderLeft_j2(layer, camera)
        return ((((self.CameraX(layer, camera) - (self.SceneWindowWidth()).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def CameraBorderLeft(*java_overload_args)
        return CameraBorderLeft_j0(*java_overload_args) if java_overload_args.length == 0
        return CameraBorderLeft_j1(*java_overload_args) if java_overload_args.length == 1
        return CameraBorderLeft_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CameraBorderLeft takes #{java_overload_args.length} arguments"
    end
    

    def CameraBorderTop_j2(layer, camera)
        return ((((self.CameraY(layer, camera) - (self.SceneWindowHeight()).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def CameraBorderRight_j2(layer, camera)
        return ((((self.CameraBorderLeft(layer, camera) + self.SceneWindowWidth()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def CameraBorderBottom_j2(layer, camera)
        return ((((self.CameraBorderTop(layer, camera) + self.SceneWindowHeight()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def CameraBorderTop_j0()
        return ((((self.CameraY("", 0) - (self.SceneWindowHeight()).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def CameraBorderTop(*java_overload_args)
        return CameraBorderTop_j1(*java_overload_args) if java_overload_args.length == 1
        return CameraBorderTop_j2(*java_overload_args) if java_overload_args.length == 2
        return CameraBorderTop_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method CameraBorderTop takes #{java_overload_args.length} arguments"
    end
    

    def CameraBorderRight_j0()
        return ((((self.CameraBorderLeft() + self.SceneWindowWidth()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def CameraBorderRight_j1(layer)
        width = self.SceneWindowWidth()
        return ((((self.CameraX(layer, 0) - (width).java_div(2) + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def CameraBorderRight(*java_overload_args)
        return CameraBorderRight_j2(*java_overload_args) if java_overload_args.length == 2
        return CameraBorderRight_j0(*java_overload_args) if java_overload_args.length == 0
        return CameraBorderRight_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method CameraBorderRight takes #{java_overload_args.length} arguments"
    end
    

    def CameraBorderBottom_j0()
        return ((((self.CameraBorderTop() + self.SceneWindowHeight()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def CameraBorderBottom(*java_overload_args)
        return CameraBorderBottom_j1(*java_overload_args) if java_overload_args.length == 1
        return CameraBorderBottom_j2(*java_overload_args) if java_overload_args.length == 2
        return CameraBorderBottom_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method CameraBorderBottom takes #{java_overload_args.length} arguments"
    end
    

    def CursorX_j0()
        return ((((self.MouseX() + self.CameraBorderLeft()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def CursorY_j0()
        return ((((self.MouseY() + self.CameraBorderTop()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def CursorX_j2(layer, camera)
        return ((((self.MouseX() + self.CameraBorderLeft(layer, camera)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def CursorX(*java_overload_args)
        return CursorX_j0(*java_overload_args) if java_overload_args.length == 0
        return CursorX_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CursorX takes #{java_overload_args.length} arguments"
    end
    

    def CursorY_j2(layer, camera)
        return ((((self.MouseY() + self.CameraBorderTop(layer, camera)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def CursorY(*java_overload_args)
        return CursorY_j0(*java_overload_args) if java_overload_args.length == 0
        return CursorY_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CursorY takes #{java_overload_args.length} arguments"
    end
    

    def Random_j1_1(range)
        return @randomFactory.getAbsoluteNextInt(((((range + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def DistanceBetweenPositions(x, y, otherX, otherY)
        x = x.to_f
        y = y.to_f
        otherX = otherX.to_f
        otherY = otherY.to_f
        dx = otherX - x
        dy = otherY - y
        return Math.sqrt(dx * dx + dy * dy)
    end
    

    def lerp(start, end_, fraction)
        fraction = fraction.to_f
        return ((((((start).to_f + ((end_).to_f - (start).to_f) * fraction).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def RandomWithStep_j3_1(min, max, step)
        min = min.to_f
        max = max.to_f
        step = step.to_f
        if max <= min || step <= 0.0
            return min
        end
        intervals = (max - min) / step
        choices = (intervals + Math.ulp(intervals)).floor + 1.0
        return (max).java_min(min + (rand * choices).floor * step)
    end
    

    def RandomWithStep_j3_2(min, max, step)
        if max <= min
            return min
        end
        stride = [1, step].max
        choices = ((jw = (((((jw = (max - min)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).java_div(stride) + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        if choices <= 2147483647
            return (((min + self.Random(((((((((choices) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * stride)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        end
        return (((((((jw = (min + ((rand * (choices).to_f)).java_d2l * stride)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def RandomWithStep(*java_overload_args)
        return RandomWithStep_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method RandomWithStep takes #{java_overload_args.length} arguments"
    end

    def RandomWithStep_j3(*java_overload_args)
        return RandomWithStep_j3_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer)
        return RandomWithStep_j3_1(*java_overload_args)
    end
    

    def RandomFloat(range)
        range = range.to_f
        if range <= 0.0
            return 0.0
        end
        return self.Random(range)
    end
    

    def Random_j1_2(range)
        range = range.to_f
        return ((@randomFactory.getAbsoluteNextInt(((range * 1000.0)).java_d2i)).to_f) / 1000.0
    end

    def Random(*java_overload_args)
        return Random_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method Random takes #{java_overload_args.length} arguments"
    end

    def Random_j1(*java_overload_args)
        return Random_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return Random_j1_2(*java_overload_args)
    end
    

    def RandomFloatInRange_j2_1(min, max)
        min = min.to_f
        max = max.to_f
        next_ = (max - min)
        nextF = next_ * 1000.0
        nextI = (nextF).java_round_i
        random = @randomFactory.getAbsoluteNextInt(nextI)
        randomF = (random).to_f
        result = min + (randomF / 1000.0)
        return result
    end
    

    def RandomFloatInRange_j2_2(min, max)
        min = min.to_f
        max = max.to_f
        nextF = (max - min) * 1000.0
        nextI = (nextF).java_round_i
        random = @randomFactory.getAbsoluteNextInt(nextI)
        randomF = (random).to_f
        result = min + (randomF / 1000.0)
        return result
    end

    def RandomFloatInRange(*java_overload_args)
        return RandomFloatInRange_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method RandomFloatInRange takes #{java_overload_args.length} arguments"
    end

    def RandomFloatInRange_j2(*java_overload_args)
        return RandomFloatInRange_j2_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric)
        return RandomFloatInRange_j2_2(*java_overload_args)
    end
    

    def Variable_j1_1(value)
        return value
    end
    

    def Variable_j1_2(value)
        value = value.to_f
        return value
    end
    

    def Variable_j1_3(value)
        value = value.to_f
        return value
    end
    

    def Variable_j1_4(value)
        return value
    end

    def Variable(*java_overload_args)
        return Variable_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method Variable takes #{java_overload_args.length} arguments"
    end

    def Variable_j1(*java_overload_args)
        return Variable_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return Variable_j1_4(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return Variable_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric)
        return Variable_j1_3(*java_overload_args)
    end
    

    def VariableString_j1_1(string)
        return string
    end
    

    def VariableString_j1_2(anyType)
        return anyType.to_s
    end
    

    def VariableString_j1_3(value)
        return value
    end

    def VariableString(*java_overload_args)
        return VariableString_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method VariableString takes #{java_overload_args.length} arguments"
    end

    def VariableString_j1(*java_overload_args)
        return VariableString_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return VariableString_j1_3(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return VariableString_j1_2(*java_overload_args)
    end
    

    def VariableChildCount_j1_1(array)
        return array.length
    end
    

    def VariableChildCount_j1_2(array)
        return array.length
    end

    def VariableChildCount(*java_overload_args)
        return VariableChildCount_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method VariableChildCount takes #{java_overload_args.length} arguments"
    end

    def VariableChildCount_j1(*java_overload_args)
        return VariableChildCount_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::String)))))
        return VariableChildCount_j1_2(*java_overload_args)
    end
    

    def GlobalVariable_j1_1(value)
        return value
    end
    

    def GlobalVariable_j1_2(value)
        value = value.to_f
        return value
    end
    

    def GlobalVariable_j1_3(value)
        return value
    end
    

    def GlobalVariable_j1_4(value)
        return value
    end

    def GlobalVariable(*java_overload_args)
        return GlobalVariable_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method GlobalVariable takes #{java_overload_args.length} arguments"
    end

    def GlobalVariable_j1(*java_overload_args)
        return GlobalVariable_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return GlobalVariable_j1_3(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return GlobalVariable_j1_4(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return GlobalVariable_j1_2(*java_overload_args)
    end
    

    def GlobalVariableString_j1_1(value)
        return (value).to_s
    end
    

    def GlobalVariableString_j1_2(value)
        return (value).to_s
    end
    

    def GlobalVariableString_j1_3(value)
        return value
    end

    def GlobalVariableString(*java_overload_args)
        return GlobalVariableString_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method GlobalVariableString takes #{java_overload_args.length} arguments"
    end

    def GlobalVariableString_j1(*java_overload_args)
        return GlobalVariableString_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return GlobalVariableString_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return GlobalVariableString_j1_3(*java_overload_args)
    end
    

    def GlobalVariableChildCount_j1_1(array)
        return array.length
    end
    

    def GlobalVariableChildCount_j1_2(array)
        return array.length
    end
    

    def GlobalVariableChildCount_j1_3(array)
        return array.length
    end

    def GlobalVariableChildCount(*java_overload_args)
        return GlobalVariableChildCount_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method GlobalVariableChildCount takes #{java_overload_args.length} arguments"
    end

    def GlobalVariableChildCount_j1(*java_overload_args)
        return GlobalVariableChildCount_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::String)))))
        return GlobalVariableChildCount_j1_2(*java_overload_args) if true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[0].empty? || java_overload_args[0][0].is_a?(::Integer))))
        return GlobalVariableChildCount_j1_3(*java_overload_args)
    end
    

    def GlobalVarToJSON_j1_1(value)
        return value
    end
    

    def GlobalVarToJSON_j1_2(value)
        return (value).to_s
    end
    

    def GlobalVarToJSON_j1_3(value)
        return (value).to_s
    end

    def GlobalVarToJSON(*java_overload_args)
        return GlobalVarToJSON_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method GlobalVarToJSON takes #{java_overload_args.length} arguments"
    end

    def GlobalVarToJSON_j1(*java_overload_args)
        return GlobalVarToJSON_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return GlobalVarToJSON_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return GlobalVarToJSON_j1_3(*java_overload_args)
    end
    

    def ToJSONType(value)
        return value.getJSONType()
    end
    

    def ToJSON_j1_1(value)
        return value.toJSONAsString()
    end
    java_overload_classes(:ToJSON_j1_1) { [::Org::Allbinary::Game::Configuration::Persistance::GDStructure] }
    

    def ToJSON_j1_2(value)
        return value
    end
    

    def ToJSON_j1_3(value)
        return (value).to_s
    end
    

    def ToJSON_j1_4(value)
        return (value).to_s
    end

    def ToJSON(*java_overload_args)
        return ToJSON_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method ToJSON takes #{java_overload_args.length} arguments"
    end

    def ToJSON_j1(*java_overload_args)
        return ToJSON_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Configuration::Persistance::GDStructure))
        return ToJSON_j1_2(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return ToJSON_j1_3(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return ToJSON_j1_4(*java_overload_args)
    end
    

    def SceneInstancesCount(size)
        return size
    end
    

    def MouseX_j0()
        return @gameGlobalsFactory.point.getX()
    end
    

    def MouseY_j0()
        return @gameGlobalsFactory.point.getY()
    end
    

    def MouseX_j2(layer, camera)
        zoom = (::Org::Allbinary::Game::Canvas::GDSceneGlobals.hasCurrent() ? ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0)
        offset = ((((self.MouseX() - (self.SceneWindowWidth()).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return ((((self.CameraX(layer, camera) + ((((((offset).to_f / zoom).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def MouseX(*java_overload_args)
        return MouseX_j0(*java_overload_args) if java_overload_args.length == 0
        return MouseX_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method MouseX takes #{java_overload_args.length} arguments"
    end
    

    def MouseY_j2(layer, camera)
        zoom = (::Org::Allbinary::Game::Canvas::GDSceneGlobals.hasCurrent() ? ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0)
        offset = ((((self.MouseY() - (self.SceneWindowHeight()).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return ((((self.CameraY(layer, camera) + ((((((offset).to_f / zoom).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def MouseY(*java_overload_args)
        return MouseY_j0(*java_overload_args) if java_overload_args.length == 0
        return MouseY_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method MouseY takes #{java_overload_args.length} arguments"
    end
    

    def CameraCenterX_j0()
        return self.CameraX("", 0)
    end
    

    def CameraCenterY_j0()
        return self.CameraY("", 0)
    end
    

    def CameraCenterX_j1(layer)
        return self.CameraX(layer, 0)
    end
    

    def CameraCenterY_j1(layer)
        return self.CameraY(layer, 0)
    end
    

    def CameraCenterX_j2(layer, camera)
        return self.CameraX(layer, camera)
    end

    def CameraCenterX(*java_overload_args)
        return CameraCenterX_j0(*java_overload_args) if java_overload_args.length == 0
        return CameraCenterX_j1(*java_overload_args) if java_overload_args.length == 1
        return CameraCenterX_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CameraCenterX takes #{java_overload_args.length} arguments"
    end
    

    def CameraCenterY_j2(layer, camera)
        return self.CameraY(layer, camera)
    end

    def CameraCenterY(*java_overload_args)
        return CameraCenterY_j0(*java_overload_args) if java_overload_args.length == 0
        return CameraCenterY_j1(*java_overload_args) if java_overload_args.length == 1
        return CameraCenterY_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CameraCenterY takes #{java_overload_args.length} arguments"
    end
    

    def CameraX_j0()
        return self.CameraX("", 0)
    end
    

    def CameraX_j2(layer, camera)
        return ((::Org::Allbinary::Game::Canvas::GDSceneGlobals.hasCurrent() ? ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.cameraLeft(layer) : 0)) + (self.SceneWindowWidth()).java_div(2)
    end

    def CameraX(*java_overload_args)
        return CameraX_j0(*java_overload_args) if java_overload_args.length == 0
        return CameraX_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CameraX takes #{java_overload_args.length} arguments"
    end
    

    def CameraY(layer, camera)
        return ((::Org::Allbinary::Game::Canvas::GDSceneGlobals.hasCurrent() ? ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.cameraTop(layer) : 0)) + (self.SceneWindowHeight()).java_div(2)
    end
    

    def CameraWidth_j0()
        return self.CameraWidth("", 0)
    end
    

    def CameraHeight_j0()
        return self.CameraHeight("", 0)
    end
    

    def CameraWidth_j2(layer, camera)
        return self.SceneWindowWidth()
    end

    def CameraWidth(*java_overload_args)
        return CameraWidth_j0(*java_overload_args) if java_overload_args.length == 0
        return CameraWidth_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CameraWidth takes #{java_overload_args.length} arguments"
    end
    

    def CameraHeight_j2(layer, camera)
        return self.SceneWindowHeight()
    end

    def CameraHeight(*java_overload_args)
        return CameraHeight_j0(*java_overload_args) if java_overload_args.length == 0
        return CameraHeight_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method CameraHeight takes #{java_overload_args.length} arguments"
    end
    

    def TimerElapsedTime(timeDelayHelper)
        return (timeDelayHelper.getElapsed(@globalsGameTickTimeDelayHelper.lastStartTime)).java_div(1000)
    end
    

    def GetArgumentAsNumber(value)
        return value
    end
    

    def trunc(value)
        value = value.to_f
        return (value).java_d2i
    end
    

    def floor_j1_1(value)
        return value
    end
    

    def floor_j1_2(value)
        return (value).to_f
    end
    

    def floor_j1_3(value)
        value = value.to_f
        return (value).floor
    end
    

    def floor_j1_4(value)
        value = value.to_f
        return ((value).floor).java_d2i
    end

    def floor(*java_overload_args)
        return floor_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method floor takes #{java_overload_args.length} arguments"
    end

    def floor_j1(*java_overload_args)
        return floor_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return floor_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return floor_j1_3(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric)
        return floor_j1_4(*java_overload_args)
    end
    

    def mod_j2_1(value, mod)
        value = value.to_f
        mod = mod.to_f
        return ((value).java_rem(mod))
    end
    

    def mod_j2_2(value, mod)
        return (value).java_rem(mod)
    end

    def mod(*java_overload_args)
        return mod_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method mod takes #{java_overload_args.length} arguments"
    end

    def mod_j2(*java_overload_args)
        return mod_j2_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer)
        return mod_j2_1(*java_overload_args)
    end
    

    def XFromAngleAndDistance(degrees, distance)
        degrees = degrees.to_f
        distance = distance.to_f
        return distance * Math.cos(((degrees) * Math::PI / 180))
    end
    

    def YFromAngleAndDistance(degrees, distance)
        degrees = degrees.to_f
        distance = distance.to_f
        return distance * Math.sin(((degrees) * Math::PI / 180))
    end
    

    def AngleDifference(first, second)
        first = first.to_f
        second = second.to_f
        return Math.IEEEremainder(first - second, 360.0)
    end
    

    def AngleBetweenPositions(x1, y1, x2, y2)
        x1 = x1.to_f
        y1 = y1.to_f
        x2 = x2.to_f
        y2 = y2.to_f
        return ((Math.atan2(y2 - y1, x2 - x1)) * 180 / Math::PI)
    end
    

    def clamp(value, minimum, maximum)
        return [maximum, [minimum, value].max].min
    end
    

    def round_j1_1(value)
        return value
    end
    

    def round_j1_2(value)
        return value
    end
    

    def round_j1_3(value)
        value = value.to_f
        return (value).java_round
    end
    

    def round_j1_4(value)
        value = value.to_f
        return ((value).java_round_i).to_f
    end

    def round(*java_overload_args)
        return round_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method round takes #{java_overload_args.length} arguments"
    end

    def round_j1(*java_overload_args)
        return round_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return round_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return round_j1_3(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric)
        return round_j1_4(*java_overload_args)
    end
    

    def abs_j1_1(value)
        return (value).abs
    end
    

    def abs_j1_2(value)
        value = value.to_f
        return (value).abs
    end
    

    def abs_j1_3(value)
        value = value.to_f
        return (value).abs
    end

    def abs(*java_overload_args)
        return abs_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method abs takes #{java_overload_args.length} arguments"
    end

    def abs_j1(*java_overload_args)
        return abs_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return abs_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric)
        return abs_j1_3(*java_overload_args)
    end
    

    def log2(value)
        return Math.log((value).to_f)
    end
    

    def sqrt(value)
        value = value.to_f
        return Math.sqrt(value)
    end
    

    def sin(angle)
        angle = angle.to_f
        return Math.sin(angle)
    end
    

    def cos(angle)
        angle = angle.to_f
        return Math.cos(angle)
    end
    

    def min_j2_1(first, second)
        first = first.to_f
        second = second.to_f
        return (first).java_min(second)
    end
    

    def max_j2_1(first, second)
        first = first.to_f
        second = second.to_f
        return (first).java_max(second)
    end
    

    def min_j2_2(min, max)
        return [min, max].min
    end

    def min(*java_overload_args)
        return min_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method min takes #{java_overload_args.length} arguments"
    end

    def min_j2(*java_overload_args)
        return min_j2_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer)
        return min_j2_1(*java_overload_args)
    end
    

    def max_j2_2(min, max)
        return [min, max].max
    end

    def max(*java_overload_args)
        return max_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method max takes #{java_overload_args.length} arguments"
    end

    def max_j2(*java_overload_args)
        return max_j2_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer)
        return max_j2_1(*java_overload_args)
    end
    

    def ceil(value)
        value = value.to_f
        return ((value).ceil).java_d2i
    end
    

    def ToRad(angdeg)
        angdeg = angdeg.to_f
        return angdeg
    end
    

    def Time(field)
        now = ::Java::Util::Date.new()
        case field
        when "timestamp"
                return now.getTime()
        when "hour"
                return now.getHours()
        when "min"
                return now.getMinutes()
        when "sec"
                return now.getSeconds()
        when "mday"
                return now.getDate()
        when "mon"
                return now.getMonth()
        when "year"
                return now.getYear()
        when "wday"
                return now.getDay()
        when "yday"
                return ((now.getTime() - ::Java::Util::Date.new(now.getYear(), 0, 0).getTime())).java_div(86400000)
        else
                return 0
        end
    end
    

    def TimeFromStart()
        return (@globalsGameTickTimeDelayHelper.getTimeFromStart()).java_div(100)
    end
    

    def NewLine()
        return @commonSeps.NEW_LINE
    end
    

    def LastTouchId()
        return 0
    end
    

    def LastEndedTouchId()
        return 0
    end
    

    def StartedTouchCount()
        return ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.startedTouches()
    end
    

    def StartedTouchId(index)
        return ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.startedId(index)
    end
    

    def TouchX_j1(touchId)
        return ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.touchCoordinate(touchId, true)
    end
    

    def TouchY_j1(touchId)
        return ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.touchCoordinate(touchId, false)
    end
    

    def TouchX_j3(touchId, name, unknown)
        return self.TouchX(touchId) + ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.cameraLeft(name)
    end

    def TouchX(*java_overload_args)
        return TouchX_j1(*java_overload_args) if java_overload_args.length == 1
        return TouchX_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method TouchX takes #{java_overload_args.length} arguments"
    end
    

    def TouchY_j3(touchId, name, unknown)
        return self.TouchY(touchId) + ::Org::Allbinary::Game::Canvas::GDSceneGlobals.current().instructions.cameraTop(name)
    end

    def TouchY(*java_overload_args)
        return TouchY_j1(*java_overload_args) if java_overload_args.length == 1
        return TouchY_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method TouchY takes #{java_overload_args.length} arguments"
    end
    

    def ToNumber(string)
        return JavaSemanticsText.parse_float(string)
    end
    

    def StrLength(string)
        return string.length
    end
    

    def StrFind(string, key)
        return string.indexOf(key)
    end
    

    def StrReplaceAll(string, find, replace)
        return string.gsub(find, replace)
    end
    

    def SubStr(string, startIndex, endIndex)
        return string[startIndex...endIndex]
    end
    

    def ToString_j1_1(value)
        return value
    end
    

    def ToString_j1_2(value)
        if self.abs(value) > 499
            return (value).to_s
        else
            return @smallIntegerSingletonFactory.getString(value)
        end
    end
    

    def ToString_j1_3(value)
        return (value).to_s
    end
    

    def LargeNumberToString_j1_1(value)
        return (value).to_s
    end
    

    def LargeNumberToString_j1_2(value)
        value = value.to_f
        return ((value).java_d2l).to_s
    end

    def LargeNumberToString(*java_overload_args)
        return LargeNumberToString_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method LargeNumberToString takes #{java_overload_args.length} arguments"
    end

    def LargeNumberToString_j1(*java_overload_args)
        return LargeNumberToString_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return LargeNumberToString_j1_2(*java_overload_args)
    end
    

    def ToString_j1_4(value)
        value = value.to_f
        @fStringMaker.delete(0, @fStringMaker.length())
        return @fStringMaker.appendfloat(value).to_s
    end

    def ToString(*java_overload_args)
        return ToString_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method ToString takes #{java_overload_args.length} arguments"
    end

    def ToString_j1(*java_overload_args)
        return ToString_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return ToString_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return ToString_j1_3(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return ToString_j1_4(*java_overload_args)
    end
    

    def ToNotString(value)
        return value
    end

    def self.instance()
        GDUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_GDUtil_instance) ? @@jfields_org_allbinary_game_layout_GDUtil_instance : nil
    end

    def self.instance=(value)
        GDUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_GDUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_GDUtil_instance = GDUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDUtil.java_static_fields
            return GDUtil.const_get(name, false) if GDUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :Date, "java/util/Date" unless const_defined?(:Date, false); end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
require "java/lang/System"

begin
    GDUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

