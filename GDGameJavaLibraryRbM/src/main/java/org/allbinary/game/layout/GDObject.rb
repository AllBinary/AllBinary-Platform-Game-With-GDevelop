#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

class GDObject
    attr_accessor :logUtil, :noDecimalTrigTable, :initialVariables, :name, :type, :behaviorArray, :isBehaviorEnabledArray, :hasBehaviorArray, :offsetBehavior, :xP, :yP, :zOrder, :placementDepthBase, :gdLayerName, :sharedFrame, :rotationP, :rotationZP, :angleP, :movement_angle, :scaleX, :scaleY, :initScaleX, :initScaleY, :customScale, :maskAnchorX, :maskAnchorY, :animation, :video, :turrets, :timeScale, :animationMixingDuration, :opacity, :basicColor, :widthAtInitialScale, :heightAtInitialScale, :width, :height, :halfWidth, :halfHeight, :updateSinceSetAngle, :forceAngle, :remainderX, :remainderY, :centeredParts, :animationParts, :orbitSurface, :boxOriginX, :boxOriginY, :centerAtOrigin, :offsetX, :offsetY

    def jfields_org_allbinary_game_layout_GDObject
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @noDecimalTrigTable = ::Org::Allbinary::MathPackage::NoDecimalTrigTable.getInstance()
        @initialVariables = GDInitialVariables.getInstance()
        @name = nil unless instance_variable_defined?(:@name)
        @type = nil unless instance_variable_defined?(:@type)
        @behaviorArray = Array.new(::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance().MAX, nil)
        @isBehaviorEnabledArray = (Array.new(10, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        @hasBehaviorArray = (Array.new(10, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        @offsetBehavior = nil unless instance_variable_defined?(:@offsetBehavior)
        @xP = 0 unless instance_variable_defined?(:@xP)
        @yP = 0 unless instance_variable_defined?(:@yP)
        @zOrder = 0 unless instance_variable_defined?(:@zOrder)
        @placementDepthBase = 0 unless instance_variable_defined?(:@placementDepthBase)
        @gdLayerName = ""
        @sharedFrame = GDObject::NO_SHARED_FRAME
        @rotationP = 0.0 unless instance_variable_defined?(:@rotationP)
        @rotationZP = 0.0 unless instance_variable_defined?(:@rotationZP)
        @angleP = 0 unless instance_variable_defined?(:@angleP)
        @movement_angle = 0 unless instance_variable_defined?(:@movement_angle)
        @scaleX = 1.0
        @scaleY = 1.0
        @initScaleX = 1.0
        @initScaleY = 1.0
        @customScale = 1.0
        @maskAnchorX = 0.0 unless instance_variable_defined?(:@maskAnchorX)
        @maskAnchorY = 0.0 unless instance_variable_defined?(:@maskAnchorY)
        @animation = 0 unless instance_variable_defined?(:@animation)
        @video = GDVideoTimeline::EMPTY
        @turrets = NO_TURRETS
        @timeScale = 1.0
        @animationMixingDuration = 0.0 unless instance_variable_defined?(:@animationMixingDuration)
        @opacity = 255.0
        @basicColor = ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().NULL_COLOR
        @widthAtInitialScale = 0 unless instance_variable_defined?(:@widthAtInitialScale)
        @heightAtInitialScale = 0 unless instance_variable_defined?(:@heightAtInitialScale)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @halfWidth = 0 unless instance_variable_defined?(:@halfWidth)
        @halfHeight = 0 unless instance_variable_defined?(:@halfHeight)
        @updateSinceSetAngle = false unless instance_variable_defined?(:@updateSinceSetAngle)
        @forceAngle = 0
        @remainderX = 0.0 unless instance_variable_defined?(:@remainderX)
        @remainderY = 0.0 unless instance_variable_defined?(:@remainderY)
        @centeredParts = NO_PARTS
        @animationParts = NO_ANIMATION_PARTS
        @orbitSurface = false unless instance_variable_defined?(:@orbitSurface)
        @boxOriginX = 0.0 unless instance_variable_defined?(:@boxOriginX)
        @boxOriginY = 0.0 unless instance_variable_defined?(:@boxOriginY)
        @centerAtOrigin = false unless instance_variable_defined?(:@centerAtOrigin)
        @offsetX = GDConfig.getInstance().getInverseScale()
        @offsetY = 1.00
    end
    

    def configureTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        minimum = minimum.to_f
        maximum = maximum.to_f
        speedMax = speedMax.to_f
        acceleration = acceleration.to_f
        deceleration = deceleration.to_f
        configured = Array.new(((((@turrets.length + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        ::Java::Lang::System.arraycopy(@turrets, 0, configured, 0, @turrets.length)
        configured[@turrets.length] = GDTurret.new(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        @turrets = configured
    end
    

    def turret(name)
        jfaN67806 = @turrets
        jfiN67806 = 0
        while jfiN67806 < jfaN67806.length
            turret = jfaN67806[jfiN67806]
            jfiN67806 += 1
            if turret.name.equals(name)
                return turret
            end
        end
        raise ::Java::Lang::IllegalArgumentException.new("Unknown turret " + (name).java_text)
    end
    

    def configureClip(frames, strip, rate, loop, volume)
        rate = rate.to_f
        volume = volume.to_f
        @video = GDVideoTimeline.new(frames, strip, rate, loop, volume)
    end
    

    def initialize(width, height, name, type)
        jfields_org_allbinary_game_layout_GDObject
        @name = name
        @type = type
        self.updateSize(width, height)
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        openGLFeatureFactory = ::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)
            @offsetBehavior = BaseOffsetBehavior.getInstance()
        else
            @offsetBehavior = OffsetBehavior.getInstance()
        end
    end
    

    def set_j4_1(unknown, x, y, zOrder)
        x = x.to_f
        y = y.to_f
        self.set(unknown, (x).java_d2i, (y).java_d2i, zOrder)
    end
    

    def set_j4_2(unknown, x, y, zOrder)
        @xP = x
        @yP = y
        @remainderX = 0.0
        @remainderY = 0.0
        @zOrder = zOrder
        @placementDepthBase = 0
    end

    def set(*java_overload_args)
        return set_j4(*java_overload_args) if java_overload_args.length == 4
        raise ArgumentError, "No method set takes #{java_overload_args.length} arguments"
    end

    def set_j4(*java_overload_args)
        return set_j4_2(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer)
        return set_j4_1(*java_overload_args)
    end
    

    def updateScale(scaleX, scaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        @initScaleX = scaleX
        @initScaleY = scaleY
        self.updateSize((((@width).to_f * scaleX)).java_d2i, (((@height).to_f * scaleY)).java_d2i)
    end
    

    def updateSize(width, height)
        @width = width
        @height = height
        @halfWidth = (width).java_div(2)
        @halfHeight = (height).java_div(2)
    end
    

    def hasEffect(name)
        return false
    end
    

    def usesMultipleDirections()
        return false
    end
    

    def Direction()
        return self.directionOrAngle()
    end
    

    def Animation()
        return @animation
    end
    

    def directionOrAngle()
        angle = self.Angle()
        if self.usesMultipleDirections()
            normalized = ((((angle).remainder(360)) + 360)).remainder(360)
            return ((((((((normalized + 22) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(45))).remainder(8)
        end
        return angle
    end
    

    def ForceAngle()
        return @forceAngle
    end
    

    def animationFrameCount()
        return 0
    end
    

    def setAnimationByIndex(index)
        return self.setAnimation(self.getAnimationFromIndex(index))
    end
    

    def getAnimationFromIndex(index)
        return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
    end
    

    def getAnimation(animationName)
        raise RuntimeError.new()
    end
    

    def setAnimation(animationName)
        return false
    end
    

    def Width(graphicsCanBeNull)
        return @width
    end
    

    def Height(graphicsCanBeNull)
        return @height
    end
    

    def addX(change)
        change = change.to_f
        @remainderX += change
        delta = (((((@remainderX).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @remainderX -= (delta).to_f
        @xP = ((((@xP + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def setX_j1_1(x)
        x = x.to_f
        self.setX((x).java_d2i)
    end
    

    def setX_j1_2(x)
        @xP = x
    end

    def setX(*java_overload_args)
        return setX_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method setX takes #{java_overload_args.length} arguments"
    end

    def setX_j1(*java_overload_args)
        return setX_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return setX_j1_1(*java_overload_args)
    end
    

    def addY(change)
        change = change.to_f
        @remainderY += change
        delta = (((((@remainderY).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @remainderY -= (delta).to_f
        @yP = ((((@yP + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def setY_j1_1(y)
        y = y.to_f
        self.setY((y).java_d2i)
    end
    

    def setY_j1_2(y)
        @yP = y
    end

    def setY(*java_overload_args)
        return setY_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method setY takes #{java_overload_args.length} arguments"
    end

    def setY_j1(*java_overload_args)
        return setY_j1_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return setY_j1_1(*java_overload_args)
    end
    

    def X()
        return @xP
    end
    

    def Y()
        return @yP
    end
    

    def AngleToObject(other)
        return self.AngleToPosition(other.CenterX(), other.CenterY())
    end
    

    def AngleToPosition(x, y)
        return (((((((Math.atan2(((((y - self.CenterY()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((x - self.CenterX()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 180 / Math::PI)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def BoundingBoxLeft()
        return self.X()
    end
    

    def BoundingBoxBottom()
        return self.Y2()
    end
    

    def BoundingBoxTop()
        return self.Y()
    end
    

    def XFromAngleAndDistance(degrees, distance)
        degrees = degrees.to_f
        distance = distance.to_f
        return (self.CenterX()).to_f + distance * Math.cos(((degrees) * Math::PI / 180))
    end
    

    def YFromAngleAndDistance(degrees, distance)
        degrees = degrees.to_f
        distance = distance.to_f
        return (self.CenterY()).to_f + distance * Math.sin(((degrees) * Math::PI / 180))
    end
    

    def BoundingBoxCenterX()
        return self.CenterX()
    end
    

    def BoundingBoxCenterY()
        return self.CenterY()
    end
    

    def BoundingBoxRight()
        return self.X2()
    end
    

    def ScaleX()
        return @scaleX
    end
    

    def ScaleY()
        return @scaleY
    end
    

    def collisionParts()
        return (@animation >= 0 && @animation < @animationParts.length ? @animationParts[@animation] : @centeredParts)
    end
    

    def intersectsCenteredParts(box)
        if @scaleX == 0.0 || @scaleY == 0.0
            return false
        end
        cx = ((box.X()).to_f + (box.width).to_f * 0.5 - box.boxOriginX * (box.scaleX).abs - (self.X()).to_f) / @scaleX
        cy = ((box.Y()).to_f + (box.height).to_f * 0.5 - box.boxOriginY * (box.scaleY).abs - (self.Y()).to_f) / @scaleY
        halfWidth = ((box.width).to_f * 0.5 / @scaleX).abs
        halfHeight = ((box.height).to_f * 0.5 / @scaleY).abs
        jfaN73648 = self.collisionParts()
        jfiN73648 = 0
        while jfiN73648 < jfaN73648.length
            vertices = jfaN73648[jfiN73648]
            jfiN73648 += 1
            separated = false
            edge = -4
            while edge < vertices.length
                next_ = (((((edge + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == vertices.length ? 0 : ((((edge + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                nx = (edge < 0 ? ((edge == -4 ? 1 : 0)) : vertices[next_ + 1] - vertices[edge + 1])
                ny = (edge < 0 ? ((edge == -2 ? 1 : 0)) : vertices[edge] - vertices[next_])
                if nx == 0.0 && ny == 0.0
                    edge = ((((edge + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                radius = halfWidth * (nx).abs + halfHeight * (ny).abs
                min = Float::INFINITY
                max = (-Float::INFINITY)
                point = 0
                while point < vertices.length
                    distance = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny
                    min = (min).java_min(distance)
                    max = (max).java_max(distance)
                    point = ((((point + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                if min > radius || max < -radius
                    separated = true
                    break
                end
                edge = ((((edge + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if !(separated)
                return true
            end
        end
        return false
    end
    

    def rotateAboutOrigin(originX, originY)
        originX = originX.to_f
        originY = originY.to_f
        @centerAtOrigin = true
        radians = ((self.Angle()) * Math::PI / 180)
        cosine = Math.cos(radians)
        sine = Math.sin(radians)
        x = (@width).to_f * 0.5 - originX
        y = (@height).to_f * 0.5 - originY
        @boxOriginX = (@width).to_f * 0.5 - (x * cosine - y * sine)
        @boxOriginY = (@height).to_f * 0.5 - (x * sine + y * cosine)
    end
    

    def CenterX()
        return (@centerAtOrigin ? self.X() : ((((self.X() + (@width).java_div(2) - (((@width).to_f * @maskAnchorX)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def CenterY()
        return (@centerAtOrigin ? self.Y() : ((((self.Y() + (@height).java_div(2) - (((@height).to_f * @maskAnchorY)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def X2()
        return ((((@xP + @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def Y2()
        return ((((@yP + @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def PointX(point)
        adjustedAngle = @angleP
        while adjustedAngle > 359
            adjustedAngle = ((((adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        while adjustedAngle < 0
            adjustedAngle = ((((adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        x = ((((@noDecimalTrigTable.cos(adjustedAngle) * (point.getX() - @halfWidth - ((@halfWidth).java_div(2))))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).java_div(@noDecimalTrigTable.SCALE)
        return ((((@xP).to_f + ((x).to_f * @offsetX) + @offsetBehavior.PointX(@halfWidth))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    

    def PointY(point)
        adjustedAngle = @angleP
        while adjustedAngle > 359
            adjustedAngle = ((((adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        while adjustedAngle < 0
            adjustedAngle = ((((adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        if point.getX() > @halfWidth
            y = ((((@noDecimalTrigTable.sin(adjustedAngle) * (point.getY() - ((@halfHeight).java_div(2))))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).java_div(@noDecimalTrigTable.SCALE)
            return ((((@yP).to_f + ((y).to_f * @offsetY) + @offsetBehavior.PointY(@halfHeight))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        else
            y = ((((@noDecimalTrigTable.sin(adjustedAngle) * -point.getY() - ((@halfHeight).java_div(2)))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).java_div(@noDecimalTrigTable.SCALE)
            return ((((@yP).to_f + ((y).to_f * @offsetY) + @offsetBehavior.PointY(@halfHeight))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        end
    end
    

    def setAngle_j1(angle)
        @angleP = angle
    end
    

    def setAngle_j2(angle, gameLayer)
        @updateSinceSetAngle = false
        adjustedAngle = angle
        while adjustedAngle > 359
            adjustedAngle = (((adjustedAngle - 360).to_i + 32768) % 65536 - 32768)
        end
        while adjustedAngle < 0
            adjustedAngle = (((adjustedAngle + 360).to_i + 32768) % 65536 - 32768)
        end
        change = ((((adjustedAngle - @angleP)).to_i + 32768) % 65536 - 32768)
        @angleP = adjustedAngle
        gameLayer.setRotation(change)
    end
    java_overload_classes(:setAngle_j2) { [nil, ::Org::Allbinary::Game::Layer::GDGameLayer] }

    def setAngle(*java_overload_args)
        return setAngle_j1(*java_overload_args) if java_overload_args.length == 1
        return setAngle_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method setAngle takes #{java_overload_args.length} arguments"
    end
    

    def Angle_j1(gameLayer)
        return @angleP
    end
    java_overload_classes(:Angle_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }
    

    def Angle_j0()
        return @angleP
    end

    def Angle(*java_overload_args)
        return Angle_j1(*java_overload_args) if java_overload_args.length == 1
        return Angle_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method Angle takes #{java_overload_args.length} arguments"
    end
    

    def Variable_j1_1(value)
        return value
    end
    

    def Variable_j1_2(value)
        value = value.to_f
        return value
    end

    def Variable(*java_overload_args)
        return Variable_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method Variable takes #{java_overload_args.length} arguments"
    end

    def Variable_j1(*java_overload_args)
        return Variable_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return Variable_j1_2(*java_overload_args)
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
        return VariableChildCount_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[0].empty? || java_overload_args[0][0].is_a?(::Integer))))
        return VariableChildCount_j1_2(*java_overload_args)
    end
    

    def ObjectName()
        return @name
    end
    

    def reset()
    end
    

    def getBehavior(index)
        return @behaviorArray[index]
    end
    

    def toShortString()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        gdObjectStrings = GDObjectStrings.getInstance()
        positionStrings = ::Org::Allbinary::MathPackage::PositionStrings.getInstance()
        commonLabels = ::Org::Allbinary::StringPackage::CommonLabels.getInstance()
        stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().COLON).append(@name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(@xP).append(positionStrings.Y_LABEL).appendint(@yP).append(commonLabels.WIDTH_LABEL).appendint(@width).append(commonLabels.HEIGHT_LABEL).appendint(@height).to_s
    end
    

    def toString()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        graphicsStrings = ::Org::Allbinary::Graphics::GraphicsStrings.getInstance()
        positionStrings = ::Org::Allbinary::MathPackage::PositionStrings.getInstance()
        commonLabels = ::Org::Allbinary::StringPackage::CommonLabels.getInstance()
        gdObjectStrings = GDObjectStrings.getInstance()
        stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().COLON).append(@name).appendint(self.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(@xP).append(positionStrings.Y_LABEL).appendint(@yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(@zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(@width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(@height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(@halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(@halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(@animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(@angleP).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(@movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(@rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(@opacity).to_s
    end
    alias_method :to_s, :toString

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NO_SHARED_FRAME, Array.new(0, nil))
            const_set(:NO_TURRETS, Array.new(0, nil))
            const_set(:NO_PARTS, Array.new(0, nil))
            const_set(:NO_ANIMATION_PARTS, Array.new(0, nil))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NO_SHARED_FRAME, :NO_TURRETS, :NO_PARTS, :NO_ANIMATION_PARTS].include?(name)
            GDObject.java_static_fields
            return GDObject.const_get(name, false) if GDObject.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehavior, "org/allbinary/game/layer/behavior/GDBehavior" unless const_defined?(:GDBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GraphicsStrings, "org/allbinary/graphics/GraphicsStrings" unless const_defined?(:GraphicsStrings, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :NoDecimalTrigTable, "org/allbinary/math/NoDecimalTrigTable" unless const_defined?(:NoDecimalTrigTable, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :PositionStrings, "org/allbinary/math/PositionStrings" unless const_defined?(:PositionStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonLabels, "org/allbinary/string/CommonLabels" unless const_defined?(:CommonLabels, false); end; end; end
autoload :BaseOffsetBehavior, "org/allbinary/game/layout/BaseOffsetBehavior" unless const_defined?(:BaseOffsetBehavior, false)
autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false)
autoload :GDInitialVariables, "org/allbinary/game/layout/GDInitialVariables" unless const_defined?(:GDInitialVariables, false)
autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false)
autoload :GDTurret, "org/allbinary/game/layout/GDTurret" unless const_defined?(:GDTurret, false)
autoload :GDVideoTimeline, "org/allbinary/game/layout/GDVideoTimeline" unless const_defined?(:GDVideoTimeline, false)
autoload :OffsetBehavior, "org/allbinary/game/layout/OffsetBehavior" unless const_defined?(:OffsetBehavior, false)
require "java/lang/System"

begin
    GDObject.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

