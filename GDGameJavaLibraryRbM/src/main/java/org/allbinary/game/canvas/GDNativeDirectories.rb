# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/io/IOException"
require "org/allbinary/game/canvas/GDDirectories"

module ::Org; module Allbinary; module Game; module Canvas

# Native host opt-in. Only single folder names under existing, trusted roots are writable. 
class GDNativeDirectories < GDDirectories
    attr_accessor :desktop, :documents

    def jfields_org_allbinary_game_canvas_GDNativeDirectories
        @desktop = nil unless instance_variable_defined?(:@desktop)
        @documents = nil unless instance_variable_defined?(:@documents)
    end
    

    def self.installConfigured()
        root = ::Java::Lang::System.getProperty("allbinary.gd.directoryRoot", "")
        if root.empty?
            return
        end
        begin
            GDDirectories.install(GDNativeDirectories.new(::Java::Io::File.new(root)))
        rescue IOError, ::Java::Lang::SecurityException => invalidRoot
            GDDirectories.install(GDDirectories.new())
        end
    end
    

    def initialize(root)
        super()
        jfields_org_allbinary_game_canvas_GDNativeDirectories
        approved = GDNativeDirectories.existing(root)
        @desktop = GDNativeDirectories.existing(::Java::Io::File.new(approved, "Desktop"))
        @documents = GDNativeDirectories.existing(::Java::Io::File.new(approved, "Documents"))
    end
    

    # throws IOException
    def self.existing(directory)
        if !(directory.isAbsolute()) || directory.getParentFile() == nil || !(::Org::Allbinary::Logic::Io::FilePackage::AbFileSystem.getInstance().isDirectory(directory.getPath())) || !(directory.equals(directory.getCanonicalFile()))
            raise IOError.new("Expected an existing, canonical directory")
        end
        return directory
    end
    

    def desktopPath()
        return @desktop.getPath()
    end
    java_overload :desktopPath, 0
    

    def documentsPath()
        return @documents.getPath()
    end
    java_overload :documentsPath, 0
    

    def self.validLeaf(name)
        if name.empty? || name.length > 255 || !((name == name.strip)) || name.end_with?(".")
            return false
        end
        index = 0
        while index < name.length
            c = name[index]
            if !(Character.isLetterOrDigit(c)) && c != " " && c != "_" && c != "-" && c != "."
                return false
            end
            index += 1
        end
        dot = name.indexOf(".")
        base = ((dot < 0 ? name : name[0...dot])).trim()
        if base.empty? || base.casecmp?("con") || base.casecmp?("prn") || base.casecmp?("aux") || base.casecmp?("nul")
            return false
        end
        return base.length != 4 || !((base[3]).match?(/\d/)) || (!(base.regionMatches(true, 0, "com", 0, 3)) && !(base.regionMatches(true, 0, "lpt", 0, 3)))
    end
    

    def makeDirectory(path)
        begin
            parent = nil
            if path.start_with?((self.desktopPath()).java_text + (::Org::Allbinary::Logic::Io::FilePackage::FileSystem.PathDelimiter()).java_text)
                parent = @desktop
            elsif path.start_with?((self.documentsPath()).java_text + (::Org::Allbinary::Logic::Io::FilePackage::FileSystem.PathDelimiter()).java_text)
                parent = @documents
            else
                return false
            end
            leaf = path[((((parent.getPath().length() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
            if !(GDNativeDirectories.validLeaf(leaf))
                return false
            end
            child = ::Java::Io::File.new(GDNativeDirectories.existing(parent), leaf)
            if !(child.equals(child.getCanonicalFile())) || ::Org::Allbinary::Logic::Io::FilePackage::AbFileSystem.getInstance().isDirectoryOrFile(child.getPath())
                return false
            end
            return child.mkdir()
        rescue IOError, ::Java::Lang::SecurityException => invalidDirectory
            return false
        end
    end
    java_overload :makeDirectory, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
end

module ::Java; module Io; autoload :File, "java/io/File" unless const_defined?(:File, false); end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :AbFileSystem, "org/allbinary/logic/io/file/AbFileSystem" unless const_defined?(:AbFileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
require "java/lang/System"

end; end; end; end

