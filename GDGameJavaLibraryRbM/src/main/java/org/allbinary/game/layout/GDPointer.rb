# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

class GDPointer
    attr_accessor :visible, :latestButton

    def jfields_org_allbinary_game_layout_GDPointer
        @visible = true
        @latestButton = 1
    end

    def initialize
        jfields_org_allbinary_game_layout_GDPointer
    end
    

    def watchButtons()
    end
    

    def recordButton(button)
        @latestButton = button
    end
    

    def latestButton()
        return @latestButton
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def self.install(pointer)
        @@instance = pointer
    end
    

    def setVisible(show)
        if @visible != show
            @visible = show
            self.updateCursor(show)
        end
    end
    

    def updateCursor(show)
    end

    def self.instance()
        GDPointer.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GDPointer.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = GDPointer.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDPointer.java_static_fields
            return GDPointer.const_get(name, false) if GDPointer.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDPointer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

