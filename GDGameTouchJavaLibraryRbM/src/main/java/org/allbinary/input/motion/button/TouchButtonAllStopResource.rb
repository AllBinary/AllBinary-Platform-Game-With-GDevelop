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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Motion; module Button

class TouchButtonAllStopResource

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:RESOURCE, "/touch_button_all_stop_64_by_64.png")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:RESOURCE].include?(name)
            TouchButtonAllStopResource.java_static_fields
            return TouchButtonAllStopResource.const_get(name, false) if TouchButtonAllStopResource.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    TouchButtonAllStopResource.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

