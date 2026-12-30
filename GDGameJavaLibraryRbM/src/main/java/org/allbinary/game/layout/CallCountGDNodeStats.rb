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

class CallCountGDNodeStats
    attr_accessor :logUtil, :TOTAL_CALLS, :SIZE, :totalCalls

    def jfields_org_allbinary_game_layout_CallCountGDNodeStats
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @TOTAL_CALLS = "total calls: "
        @SIZE = 16
        @totalCalls = Array.new(@SIZE) { Array.new(15000, 0) }
    end

    def initialize
        jfields_org_allbinary_game_layout_CallCountGDNodeStats
    end
    

    def reset()
        index2 = 0
        while index2 < @SIZE
            index = 0
            while index < 15000
                @totalCalls[index2][index] = 0
                index += 1
            end
            index2 += 1
        end
    end
    

    def push(index, name)
        @totalCalls[index][name] = ((jw = (@totalCalls[index][name] + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
    end
    

    def log(stringBuilder)
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        stringBuilder.delete(0, stringBuilder.length())
        stringBuilder.append(@TOTAL_CALLS)
        index = 0
        while index < @SIZE
            index2 = 0
            while index2 < 15000
                if @totalCalls[index][index2] > 20
                    stringBuilder.appendint(index)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(index2)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendlong(@totalCalls[index][index2])
                end
                index2 += 1
            end
            index += 1
        end
        stringBuilder.append(commonSeps.NEW_LINE)
        if stringBuilder.length() > ((((@TOTAL_CALLS.length + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @logUtil.putF(stringBuilder.to_s, self, commonStrings.PROCESS)
        end
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end

end; end; end; end

