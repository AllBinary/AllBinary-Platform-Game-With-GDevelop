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
require "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent"

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; module Builtin

class GDWhileEvent < GDStandardEvent
    attr_accessor :whileConditionInstructionList, :infiniteLoopWarning, :justCreatedByTheUser

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDWhileEvent
        @whileConditionInstructionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @infiniteLoopWarning = false unless instance_variable_defined?(:@infiniteLoopWarning)
        @justCreatedByTheUser = false unless instance_variable_defined?(:@justCreatedByTheUser)
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDWhileEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @justCreatedByTheUser = false
        @infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING)
        whileConditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS)
        size = whileConditionJSONArray.length()
        nextJSONObject = nil
        index = 0
        while index < size
            nextJSONObject = whileConditionJSONArray.getJSONObject(index)
            @whileConditionInstructionList.add(::Org::Allbinary::Gdevelop::Json::Event::GDInstruction.new(nextJSONObject))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDExpression, "org/allbinary/gdevelop/json/event/GDExpression" unless const_defined?(:GDExpression, false); end; end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDInstruction, "org/allbinary/gdevelop/json/event/GDInstruction" unless const_defined?(:GDInstruction, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end

end; end; end; end; end; end

