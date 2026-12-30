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
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/system/security/licensing/ClientInformationFactory"

module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing

class GDGameClientInformationInterfaceFactory < ClientInformationFactory
    

    def self.getFactoryInstance()
        return @@jfields_org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory_instance
    end
    

    def getInstance()
        return GDGamePCClientInformation.instance
    end
    java_overload :getInstance, 0

    def self.instance()
        GDGameClientInformationInterfaceFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory_instance) ? @@jfields_org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory_instance : nil
    end

    def self.instance=(value)
        GDGameClientInformationInterfaceFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory_instance = GDGameClientInformationInterfaceFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDGameClientInformationInterfaceFactory.java_static_fields
            return GDGameClientInformationInterfaceFactory.const_get(name, false) if GDGameClientInformationInterfaceFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ClientInformation, "org/allbinary/logic/system/security/licensing/ClientInformation" unless const_defined?(:ClientInformation, false)
autoload :GDGamePCClientInformation, "org/allbinary/logic/system/security/licensing/GDGamePCClientInformation" unless const_defined?(:GDGamePCClientInformation, false)

begin
    GDGameClientInformationInterfaceFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

