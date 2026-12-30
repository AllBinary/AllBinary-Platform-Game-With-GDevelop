# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

class CallStackGDNodeStats
    attr_accessor :logUtil, :SIZE, :callStack, :total

    def jfields_org_allbinary_game_layout_CallStackGDNodeStats
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @SIZE = 16
        @callStack = Array.new(@SIZE) { Array.new(6000, 0) }
        @total = 0
    end

    def initialize
        jfields_org_allbinary_game_layout_CallStackGDNodeStats
    end
    

    def reset()
        index2 = 0
        while index2 < @SIZE
            index = 0
            while index < @total
                @callStack[index2][index] = 0
                index += 1
            end
            index2 += 1
        end
        @total = 0
    end
    

    def push(index, name)
        (java_aN66156 = @callStack[index]; java_iN66156 = (jp = @total; @total = ((((@total + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN66156[java_iN66156] = name)
    end
    

    def log(stringBuilder, anyType)
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        stringBuilder.delete(0, stringBuilder.length())
        index2 = 0
        while index2 < @total
            index = 0
            while index < @SIZE
                if @callStack[index][index2] != 0
                    stringBuilder.appendint(index2)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(index)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(@callStack[index][index2])
                    stringBuilder.append(commonSeps.SEMICOLON)
                    if stringBuilder.length() > 256
                        @logUtil.putF(stringBuilder.to_s, anyType, commonStrings.PROCESS)
                        stringBuilder.delete(0, stringBuilder.length())
                    end
                end
                index += 1
            end
            index2 += 1
        end
        if stringBuilder.length() > 0
            @logUtil.putF(stringBuilder.to_s, anyType, commonStrings.PROCESS)
        end
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end

end; end; end; end

