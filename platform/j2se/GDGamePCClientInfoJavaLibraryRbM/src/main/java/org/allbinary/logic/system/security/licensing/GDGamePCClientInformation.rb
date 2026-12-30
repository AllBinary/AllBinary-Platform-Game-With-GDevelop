#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.logic.system.security.licensing

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/system/security/licensing/AbeClientInformation"

module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing

class GDGamePCClientInformation < AbeClientInformation
    

    def initialize()
        super((::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo.getInstance().getName()).java_text + (PC_DESC).java_text, ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo.getInstance().getVersion(), (::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo.getInstance().getName()).java_text + (PC_DESC).java_text + (::Org::Allbinary::StringPackage::CommonSeps.getInstance().SPACE).java_text + (::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo.getInstance().getVersion()).java_text, ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo.getInstance().toShortString())
    end

    def self.instance()
        GDGamePCClientInformation.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_security_licensing_GDGamePCClientInformation_instance) ? @@jfields_org_allbinary_logic_system_security_licensing_GDGamePCClientInformation_instance : nil
    end

    def self.instance=(value)
        GDGamePCClientInformation.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_security_licensing_GDGamePCClientInformation_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:PC_DESC, "PC")
        begin
            @@jfields_org_allbinary_logic_system_security_licensing_GDGamePCClientInformation_instance = GDGamePCClientInformation.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:PC_DESC].include?(name)
            GDGamePCClientInformation.java_static_fields
            return GDGamePCClientInformation.const_get(name, false) if GDGamePCClientInformation.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end

begin
    GDGamePCClientInformation.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

