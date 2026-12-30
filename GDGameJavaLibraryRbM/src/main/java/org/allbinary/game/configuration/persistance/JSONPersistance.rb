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
# package org.allbinary.game.configuration.persistance

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/configuration/persistance/BasicPersitance"

module ::Org; module Allbinary; module Game; module Configuration; module Persistance

class JSONPersistance < BasicPersitance
    attr_accessor :tsUtil

    def jfields_org_allbinary_game_configuration_persistance_JSONPersistance
        @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
    end
    

    def initialize(recordId)
        super(recordId)
        jfields_org_allbinary_game_configuration_persistance_JSONPersistance
    end
    

    def getRecordId(client)
        return JSONPersistance.recordName(JSONPersistance.superclass.java_super_method(:getRecordId, 1).bind(self).call(client))
    end
    java_overload :getRecordId, 1, -> { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) end
    

    def self.recordName(fullName)
        if fullName.length <= 32
            return fullName
        end
        suffix = ((fullName.hashCode()) & 0xFFFFFFFF).to_s(16)
        return fullName[0...((((31 - suffix.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + "_" + (suffix).java_text
    end
    

    # throws Exception
    def loadAll_j1(abeClientInformation)
        self.loadAll(abeClientInformation, 1)
    end
    java_overload_classes(:loadAll_j1) { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface] }
    

    # throws Exception
    def loadAll_j2(abeClientInformation, size)
        recordStore = ::Javax::Microedition::Rms::RecordStore.openRecordStore(self.getRecordId(abeClientInformation), true)
        recordEnum = recordStore.enumerateRecords(NullRecordFilter::NULL_RECORD_FILTER, NullRecordComparator::NULL_RECORD_COMPARATOR, true)
        @logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(@persistanceStrings.NUMBER_OF_RECORDS).appendint(((recordEnum.numRecords()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).to_s, self, @persistanceStrings.LOAD_ALL)
        smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        byteArrayInputStream = nil
        inputStream = nil
        value = nil
        id = 0
        while recordEnum.hasNextElement()
            id = recordEnum.nextRecordId()
            stringBuffer.delete(0, stringBuffer.length())
            @logUtil.putF(stringBuffer.append(JSON_).append(@persistanceStrings.LOADING_ID).appendint(id).to_s, self, @persistanceStrings.LOAD_ALL)
            byteArrayInputStream = ::Java::Io::ByteArrayInputStream.new(@tsUtil.getRecord(recordStore, id))
            inputStream = ::Java::Io::DataInputStream.new(byteArrayInputStream)
            index = 0
            while index < size
                value = inputStream.readUTF()
                @logUtil.putF(value, self, @persistanceStrings.LOAD_ALL)
                @valueList.add(value)
                index += 1
            end
            @idList.add(smallIntegerSingletonFactory.getAt(id))
        end
        recordStore.closeRecordStore()
    end
    java_overload_classes(:loadAll_j2) { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface, nil] }

    def loadAll(*java_overload_args)
        return loadAll_j1(*java_overload_args) if java_overload_args.length == 1
        return loadAll_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method loadAll takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def save(abeClientInformation, stringAsJSON)
        @logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(JSON_).append(@persistanceStrings.SAVING).append(stringAsJSON).to_s, self, @commonStrings.SAVE)
        recordStore = ::Javax::Microedition::Rms::RecordStore.openRecordStore(self.getRecordId(abeClientInformation), true)
        byteArrayOutputStream = ::Java::Io::ByteArrayOutputStream.new()
        outputStream = ::Java::Io::DataOutputStream.new(byteArrayOutputStream)
        outputStream.writeUTF(stringAsJSON)
        savedGameBytes = byteArrayOutputStream.toByteArray()
        begin
            records = recordStore.enumerateRecords(NullRecordFilter::NULL_RECORD_FILTER, NullRecordComparator::NULL_RECORD_COMPARATOR, false)
            begin
                if records.hasNextElement()
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.length)
                else
                    recordStore.addRecord(savedGameBytes, 0, savedGameBytes.length)
                end
            ensure
                records.destroy()
            end
        ensure
            recordStore.closeRecordStore()
        end
    end
    java_overload :save, 2, -> { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def getJSONAsString()
        if @valueList.size() > 0
            return @valueList.get(0)
        end
        return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
    end
    java_overload :getJSONAsString, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:JSON_, "JSON ")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:JSON_].include?(name)
            JSONPersistance.java_static_fields
            return JSONPersistance.const_get(name, false) if JSONPersistance.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Io; autoload :ByteArrayInputStream, "java/io/ByteArrayInputStream" unless const_defined?(:ByteArrayInputStream, false); end; end
module ::Java; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end
module ::Java; module Io; autoload :DataInputStream, "java/io/DataInputStream" unless const_defined?(:DataInputStream, false); end; end
module ::Java; module Io; autoload :DataOutputStream, "java/io/DataOutputStream" unless const_defined?(:DataOutputStream, false); end; end
module ::Javax; module Microedition; module Rms; autoload :RecordEnumeration, "javax/microedition/rms/RecordEnumeration" unless const_defined?(:RecordEnumeration, false); end; end; end
module ::Javax; module Microedition; module Rms; autoload :RecordStore, "javax/microedition/rms/RecordStore" unless const_defined?(:RecordStore, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
autoload :NullRecordComparator, "org/allbinary/game/configuration/persistance/NullRecordComparator" unless const_defined?(:NullRecordComparator, false)
autoload :NullRecordFilter, "org/allbinary/game/configuration/persistance/NullRecordFilter" unless const_defined?(:NullRecordFilter, false)

begin
    JSONPersistance.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

