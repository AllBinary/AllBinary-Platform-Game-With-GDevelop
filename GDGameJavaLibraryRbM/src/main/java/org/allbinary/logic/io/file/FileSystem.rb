# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic.io.file

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Io; module FilePackage

class FileSystem
    

    def self.PathExists(path)
        return AbFileSystem.getInstance().isDirectoryOrFile(path)
    end
    

    def self.LoadStringFromFileSync(path)
        logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        logUtil.putF(path, commonStrings, commonStrings.PROCESS)
        return AbFileSystem.getInstance().readAsString(path)
    end
    

    def self.DirectoryName(currentDirPath)
        name = ::Org::Allbinary::Logic::Io::Path::AbPathData.getInstance().removeNameFromPath(currentDirPath)
        return name
    end
    

    def self.ReadDirectory(currentDirPath, fileList)
        _PAGE_SIZE = 15
        logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        path = FileSystem.FixPath(currentDirPath)
        realFilePathAsStringArray = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path)
        if (realFilePathAsStringArray).equal?(nil)
            return Array.new(_PAGE_SIZE, nil)
        end
        totalPages = ((((((realFilePathAsStringArray.length).java_idiv(_PAGE_SIZE)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        fileList = Array.new(((((totalPages * _PAGE_SIZE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        size = realFilePathAsStringArray.length
        logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append("FileSystem::ReadDirectory - total files: ").appendint(size).to_s, currentDirPath, commonStrings.PROCESS)
        remainingPageSize = ((((fileList.length - realFilePathAsStringArray.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        index = size
        while index < remainingPageSize
            fileList[index] = stringUtil.EMPTY_STRING
            index += 1
        end
        index = 0
        while index < size
            fileList[index] = realFilePathAsStringArray[index]
            index += 1
        end
        return fileList
    end
    

    def self.FixPath(path)
        if path.end_with?(::Org::Allbinary::StringPackage::CommonSeps.getInstance().COLON)
            return (path).java_text + (FilePathData.getInstance().SEPARATORCHAR).java_text
        end
        return path
    end
    

    def self.DesktopPath()
        return ::Org::Allbinary::Game::Layout::GDScreenshot.getInstance().desktopPath()
    end
    

    def self.UserHomePath()
        return ::Org::Allbinary::Logic::System::Os::SystemProperties.getInstance().getUserHomePath()
    end
    

    def self.PathDelimiter()
        _SEPARATOR = FilePathData.getInstance().SEPARATORCHAR
        return _SEPARATOR
    end
    

    def self.ExtensionName(fullPath)
        pathData = ::Org::Allbinary::Logic::Io::Path::AbPathData.getInstance()
        name = pathData.getNameFromPath(fullPath)
        if name.start_with?(pathData.EXTENSION_SEP)
            return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        else
            return pathData.getExtensionWithDot(name)
        end
    end
    

    def self.main(args)
    end
end

module ::Org; module Allbinary; module Game; module Layout; autoload :GDScreenshot, "org/allbinary/game/layout/GDScreenshot" unless const_defined?(:GDScreenshot, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module Path; autoload :AbPathData, "org/allbinary/logic/io/path/AbPathData" unless const_defined?(:AbPathData, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Os; autoload :SystemProperties, "org/allbinary/logic/system/os/SystemProperties" unless const_defined?(:SystemProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
autoload :AbFileSystem, "org/allbinary/logic/io/file/AbFileSystem" unless const_defined?(:AbFileSystem, false)
autoload :FilePathData, "org/allbinary/logic/io/file/FilePathData" unless const_defined?(:FilePathData, false)

end; end; end; end; end

