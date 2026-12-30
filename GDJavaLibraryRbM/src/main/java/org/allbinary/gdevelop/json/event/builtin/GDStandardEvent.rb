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

class GDStandardEvent < ::Org::Allbinary::Gdevelop::Json::Event::GDEvent
    attr_accessor :conditionList, :actionList, :eventList

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDStandardEvent
        @conditionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @actionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @eventList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDStandardEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        eventFactory = GDEventFactory.getInstance()
        conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS)
        size = conditionJSONArray.length()
        nextJSONObject = nil
        index = 0
        while index < size
            nextJSONObject = conditionJSONArray.getJSONObject(index)
            @conditionList.add(::Org::Allbinary::Gdevelop::Json::Event::GDInstruction.new(nextJSONObject))
            index += 1
        end
        actionJSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS)
        size = actionJSONArray.length()
        index = 0
        while index < size
            nextJSONObject = actionJSONArray.getJSONObject(index)
            @actionList.add(::Org::Allbinary::Gdevelop::Json::Event::GDInstruction.new(nextJSONObject))
            index += 1
        end
        if jsonObject.has(gdProjectStrings.EVENTS)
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
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDInstruction, "org/allbinary/gdevelop/json/event/GDInstruction" unless const_defined?(:GDInstruction, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDEventFactory, "org/allbinary/gdevelop/json/event/builtin/GDEventFactory" unless const_defined?(:GDEventFactory, false)

end; end; end; end; end; end

