# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Local save slots for primitive scene variables and sprite placements. 
class GDSceneSave
    attr_accessor :settings, :saveFrame, :loadFrame, :lastSave, :lastLoad, :saved, :loaded
    class Profiles
        attr_accessor :standard, :names

        def jfields_org_allbinary_game_canvas_GDSceneSave_Profiles
            @standard = false unless instance_variable_defined?(:@standard)
            @names = nil unless instance_variable_defined?(:@names)
        end
        

        def initialize(standard, names)
            jfields_org_allbinary_game_canvas_GDSceneSave_Profiles
            @standard = standard
            @names = names.split(",")
        end
        

        def allows(profile)
            (profile.java_split(",")).java_for_each do |candidate|
                value = candidate.strip
                if (value.empty? || GDSceneSave::DEFAULT.equals(value)) && @standard
                    return true
                end
                if value.empty?
                    next
                end
                jfaN66218 = @names
                jfiN66218 = 0
                while jfiN66218 < jfaN66218.length
                    name = jfaN66218[jfiN66218]
                    jfiN66218 += 1
                    if (value == name.strip)
                        return true
                    end
                end
            end
            return false
        end
    end
    class Definition
        attr_accessor :profiles, :types, :globals, :locals

        def jfields_org_allbinary_game_canvas_GDSceneSave_Definition
            @profiles = ::Java::Util::HashMap.new()
            @types = ::Java::Util::HashMap.new()
            @globals = ::Java::Util::ArrayList.new()
            @locals = ::Java::Util::ArrayList.new()
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDSceneSave_Definition
        end
        

        def variable(name, global)
            if global
                @globals.add(name)
            else
                @locals.add(name)
            end
        end
        

        def anyType(name, factory, standard, profiles)
            @profiles.put(name, Profiles.new(standard, profiles))
            @types.put(name, factory)
        end
    end

    def jfields_org_allbinary_game_canvas_GDSceneSave
        @settings = ::Java::Util::HashMap.new()
        @saveFrame = -1
        @loadFrame = -1
        @lastSave = -1
        @lastLoad = -1
        @saved = false unless instance_variable_defined?(:@saved)
        @loaded = false unless instance_variable_defined?(:@loaded)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDSceneSave
    end
    

    def clear()
        @saveFrame = -1
        @loadFrame = -1
        @lastSave = -1
        @lastLoad = -1
        @settings.clear()
    end
    

    def configure(name, standard, profiles)
        @settings.put(name, Profiles.new(standard, profiles))
    end
    

    def completed(save, success, frame)
        return (save ? @saveFrame == frame && @saved == success : @loadFrame == frame && @loaded == success)
    end
    

    def elapsed(save, now)
        then_ = (save ? @lastSave : @lastLoad)
        return (then_ < 0 ? -1 : ((((jw = (now - then_)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).to_f * 0.001)
    end
    

    def allowed(variable, profile)
        if @settings.containsKey(variable)
            return @settings.get(variable).allows(profile)
        end
        return profile.empty? || DEFAULT.equals(profile)
    end
    

    # throws Exception
    def variables(vars, scope, names, profile, data, save)
        (names).java_for_each do |name|
            if !(self.allowed(name, profile))
                next
            end
            if save
                value = vars.get(scope, name)
                if value.is_a?(Number) || value.is_a?(String) || value.is_a?(Object)
                    data.put(name, value)
                end
            elsif data.has(name)
                vars.set(scope, name, data.get(name))
            end
        end
    end
    

    # throws Exception
    def self.capture(factory)
        records = ::Org::Json::Me::JSONArray.new()
        i = 0
        while i < factory.instances.size()
            layer = factory.instances.get(i)
            if layer.isDestroyed()
                i += 1; next
            end
            anyType = layer.gdObject
            row = ::Org::Json::Me::JSONObject.new()
            row.put("x", anyType.X())
            row.put("y", anyType.Y())
            row.put("angle", ((anyType.Angle()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
            row.put("animation", anyType.animation)
            row.put("z", anyType.zOrder)
            row.put("layer", anyType.gdLayerName)
            row.put("visible", layer.isVisible())
            records.put(row)
            i += 1
        end
        return records
    end
    

    # throws Exception
    def self.restore(state, factory, records)
        i = ((((factory.instances.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= records.length()
            (factory.instances.get(i)).setDestroyed(true)
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        i = 0
        while i < records.length()
            row = records.getJSONObject(i)
            x = row.getInt("x")
            y = row.getInt("y")
            layerName = row.getString("layer")
            layer = (i < factory.instances.size() ? factory.instances.get(i) : factory.create(state, x, y, layerName))
            anyType = layer.gdObject
            anyType.gdLayerName = layerName
            anyType.zOrder = row.getInt("z")
            layer.setPosition(x, y, anyType.zOrder)
            layer.updateGDObject(0)
            if anyType.setAnimationByIndex(row.getInt("animation"))
                layer.resetAnimation()
            end
            anyType.setAngle(((((row.getInt("angle")).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768), layer)
            if state.hasPhysics()
                state.physics().restorePlacement(layer)
            end
            layer.setVisible(row.getBoolean("visible"))
            i += 1
        end
    end
    

    def run(state, scene, globals, definition, slot, profile, save, client)
        name = "GDState_" + slot.gsub("/", "_").replace("\\", "_")
        begin
            data = nil
            if save
                data = ::Org::Json::Me::JSONObject.new()
                data.put("globals", ::Org::Json::Me::JSONObject.new())
                data.put("scene", ::Org::Json::Me::JSONObject.new())
                data.put("sprites", ::Org::Json::Me::JSONObject.new())
            else
                data = state.load(name, client, false).getJSONObject("snapshot").getJSONObject("value")
            end
            self.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save)
            self.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save)
            sprites = data.getJSONObject("sprites")
            (definition.types.keySet()).java_for_each do |type|
                if !(definition.profiles.get(type).allows(profile))
                    next
                end
                factory = definition.types.get(type)
                if save
                    sprites.put(type, GDSceneSave.capture(factory))
                elsif sprites.has(type)
                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type))
                end
            end
            if save
                state.storeValue(name, ::Org::Json::Me::JSONObject.new(), "snapshot", data, client)
                @lastSave = state.sceneTime()
                @saved = true
            else
                @lastLoad = state.sceneTime()
                @loaded = true
            end
        rescue StandardError => failure
            if save
                @saved = false
            else
                @loaded = false
            end
        end
        if save
            @saveFrame = state.frameIndex()
        else
            @loadFrame = state.frameIndex()
        end
        return (save ? @saved : @loaded)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:DEFAULT, "default")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:DEFAULT].include?(name)
            GDSceneSave.java_static_fields
            return GDSceneSave.const_get(name, false) if GDSceneSave.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
autoload :GDExtensionObjectList, "org/allbinary/game/canvas/GDExtensionObjectList" unless const_defined?(:GDExtensionObjectList, false)
autoload :GDGlobals, "org/allbinary/game/canvas/GDGlobals" unless const_defined?(:GDGlobals, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDInstructionVariables, "org/allbinary/game/canvas/GDInstructionVariables" unless const_defined?(:GDInstructionVariables, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)

begin
    GDSceneSave.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

