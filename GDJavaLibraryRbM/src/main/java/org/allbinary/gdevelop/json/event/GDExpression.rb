# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json.event

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json; module Event

class GDExpression
    attr_accessor :plainString

    def jfields_org_allbinary_gdevelop_json_event_GDExpression
        @plainString = nil unless instance_variable_defined?(:@plainString)
    end
    

    def initialize(plainString)
        jfields_org_allbinary_gdevelop_json_event_GDExpression
        @plainString = plainString
    end
    

    def toString()
        return @plainString
    end
    alias_method :to_s, :toString
end

end; end; end; end; end

