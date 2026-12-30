# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json.event.builtin

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/gdevelop/json/event/GDEvent"

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; module Builtin

class GDGroupEvent < ::Org::Allbinary::Gdevelop::Json::Event::GDEvent
    attr_accessor :name, :source, :creationTime, :colorR, :colorG, :colorB, :parametersExpressionList, :eventList

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDGroupEvent
        @name = nil unless instance_variable_defined?(:@name)
        @source = nil unless instance_variable_defined?(:@source)
        @creationTime = 0 unless instance_variable_defined?(:@creationTime)
        @colorR = 0 unless instance_variable_defined?(:@colorR)
        @colorG = 0 unless instance_variable_defined?(:@colorG)
        @colorB = 0 unless instance_variable_defined?(:@colorB)
        @parametersExpressionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @eventList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDGroupEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        eventFactory = GDEventFactory.getInstance()
        @name = jsonObject.getString(gdProjectStrings.NAME)
        @source = jsonObject.getString(gdProjectStrings.SOURCE)
        @creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME)
        @colorR = jsonObject.getInt(gdProjectStrings.COLOR_R)
        @colorG = jsonObject.getInt(gdProjectStrings.COLOR_G)
        @colorB = jsonObject.getInt(gdProjectStrings.COLOR_B)
        expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        size = expressionJSONArray.length()
        nextJSONObject = nil
        index = 0
        while index < size
            @parametersExpressionList.add(::Org::Allbinary::Gdevelop::Json::Event::GDExpression.new(expressionJSONArray.getString(index)))
            index += 1
        end
        eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size = eventJSONArray.length()
        index = 0
        while index < size
            nextJSONObject = eventJSONArray.getJSONObject(index)
            @eventList.add(eventFactory.create(nextJSONObject))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDExpression, "org/allbinary/gdevelop/json/event/GDExpression" unless const_defined?(:GDExpression, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDEventFactory, "org/allbinary/gdevelop/json/event/builtin/GDEventFactory" unless const_defined?(:GDEventFactory, false)

end; end; end; end; end; end

