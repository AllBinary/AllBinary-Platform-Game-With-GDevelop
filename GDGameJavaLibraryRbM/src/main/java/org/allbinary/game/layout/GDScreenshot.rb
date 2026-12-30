# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

# Capture the game's published frame through the current rendering backend. 
class GDScreenshot
    

    def self.install(service)
        @@backend = service
    end
    

    def self.getInstance()
        return @@backend
    end
    

    def desktopPath()
        return ::Java::Io::File.new(::Java::Lang::System.getProperty("user.home"), "Desktop").getPath()
    end
    

    # throws Exception
    def save(filename)
        raise ::Java::Lang::UnsupportedOperationException.new("No screenshot backend installed")
    end

    def self.backend()
        GDScreenshot.java_static_fields unless @java_static_fields_started
        return defined?(@@backend) ? @@backend : nil
    end

    def self.backend=(value)
        GDScreenshot.java_static_fields unless @java_static_fields_started
        @@backend = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@backend = GDScreenshot.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDScreenshot.java_static_fields
            return GDScreenshot.const_get(name, false) if GDScreenshot.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Io; autoload :File, "java/io/File" unless const_defined?(:File, false); end; end
require "java/lang/System"

begin
    GDScreenshot.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

