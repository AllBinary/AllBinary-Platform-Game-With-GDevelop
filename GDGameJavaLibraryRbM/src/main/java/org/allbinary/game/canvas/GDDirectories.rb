# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Host capability for the synchronous, single-directory GDevelop action. 
class GDDirectories
    

    def self.install(service)
        @@service = service
    end
    

    def self.getInstance()
        return @@service
    end
    

    def desktopPath()
        return ::Org::Allbinary::Logic::Io::FilePackage::FileSystem.DesktopPath()
    end
    

    def documentsPath()
        return ""
    end
    

    def makeDirectory(path)
        return false
    end

    def self.service()
        GDDirectories.java_static_fields unless @java_static_fields_started
        return defined?(@@service) ? @@service : nil
    end

    def self.service=(value)
        GDDirectories.java_static_fields unless @java_static_fields_started
        @@service = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:OK, "ok")
        const_set(:ERROR, "error")
        begin
            @@service = GDDirectories.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:OK, :ERROR].include?(name)
            GDDirectories.java_static_fields
            return GDDirectories.const_get(name, false) if GDDirectories.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end

begin
    GDDirectories.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

