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
require "org/allbinary/input/motion/button/BaseTouchInput"

module ::Org; module Allbinary; module Input; module Motion; module Button

class GDGameNeededTouchButtonsBuilder < ::Org::Allbinary::Input::Motion::Button::BaseTouchInput
    attr_accessor :logUtil

    def jfields_org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end

    def initialize
        super()
        jfields_org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder
    end
    

    def self.getInstance(sensorGameUpdateProcessor)
        return @@jfields_org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder_instance
    end
    

    def build()
        @logUtil.putF(@commonStrings.START, self, "build")
    end
    java_overload :build, 0

    def self.instance()
        GDGameNeededTouchButtonsBuilder.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder_instance) ? @@jfields_org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder_instance : nil
    end

    def self.instance=(value)
        GDGameNeededTouchButtonsBuilder.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder_instance = GDGameNeededTouchButtonsBuilder.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDGameNeededTouchButtonsBuilder.java_static_fields
            return GDGameNeededTouchButtonsBuilder.const_get(name, false) if GDGameNeededTouchButtonsBuilder.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogFactory, "org/allbinary/logic/communication/log/LogFactory" unless const_defined?(:LogFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Gyro; autoload :SensorGameUpdateProcessor, "org/allbinary/input/gyro/SensorGameUpdateProcessor" unless const_defined?(:SensorGameUpdateProcessor, false); end; end; end; end

begin
    GDGameNeededTouchButtonsBuilder.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

