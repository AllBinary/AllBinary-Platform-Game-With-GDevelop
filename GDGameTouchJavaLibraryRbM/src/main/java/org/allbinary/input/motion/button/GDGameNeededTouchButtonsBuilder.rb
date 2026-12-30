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
# package org.allbinary.input.motion.button

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Motion; module Button

class GDGameNeededTouchButtonsBuilder
    

    def self.getInstance(sensorGameUpdateProcessor)
        if sensorGameUpdateProcessor.isAnySensor()
            return GDGameNeededWithSensorTouchButtonsBuilder.new()
        elsif TouchScreenFactory.getInstance().isMultiTouch()
            return GDGameNeededMultiTouchButtonsBuilder.new()
        else
            return GDGameNeededMultiTouchButtonsBuilder.new()
        end
    end
end

module ::Org; module Allbinary; module Input; module Gyro; autoload :SensorGameUpdateProcessor, "org/allbinary/input/gyro/SensorGameUpdateProcessor" unless const_defined?(:SensorGameUpdateProcessor, false); end; end; end; end
autoload :BaseTouchInput, "org/allbinary/input/motion/button/BaseTouchInput" unless const_defined?(:BaseTouchInput, false)
autoload :GDGameNeededMultiTouchButtonsBuilder, "org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder" unless const_defined?(:GDGameNeededMultiTouchButtonsBuilder, false)
autoload :GDGameNeededWithSensorTouchButtonsBuilder, "org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder" unless const_defined?(:GDGameNeededWithSensorTouchButtonsBuilder, false)
autoload :TouchScreenFactory, "org/allbinary/input/motion/button/TouchScreenFactory" unless const_defined?(:TouchScreenFactory, false)

end; end; end; end; end

