# Generated Code Do Not Modify
# frozen_string_literal: false

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/microemu/app/MidletJOGLInterface"
require "org/allbinary/game/GDGameMIDlet"

class GDGameMIDlet < ::Org::Allbinary::Game::GDGameMIDlet
    include ::Org::Microemu::App::MidletJOGLInterface
    attr_accessor :DEVICE_ID, :motionRecognizer, :dragged

    def jfields_GDGameMIDlet
        @DEVICE_ID = 0
        @motionRecognizer = ::Org::Allbinary::Input::Motion::AllMotionRecognizer.new()
        @dragged = false
    end
    

    def initialize()
        super(::Org::Allbinary::Logic::System::Security::Licensing::GDGameClientInformationInterfaceFactory.getFactoryInstance())
        jfields_GDGameMIDlet
        ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo.setTempClientInformation(::Org::Allbinary::Logic::System::Security::Licensing::GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance())
        motionGesturesHandler = @motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler()
        motionGesturesHandler.addListenerInterface(::Org::Allbinary::Input::Motion::Gesture::Observer::GameMotionGestureListener.new(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureReceiveInterfaceFactory.getInstance()))
        motionGesturesHandler.addListenerInterface(::Org::Allbinary::Input::Motion::Gesture::Observer::GDGameMotionGestureListener.new())
        ::Org::Allbinary::Game::Init::DefaultGameInitializationListener.new()
    end
    

    def init()
        begin
            logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
            logUtil.putF(@commonStrings.START, self, @commonStrings.INIT)
            ::Org::Allbinary::DataPackage::Resource::ResourceUtil.getInstance().setClassLoader(self.class.getClassLoader())
            features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
            gameFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::GameFeatureFactory.getInstance()
            inputFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::InputFeatureFactory.getInstance()
            graphicsFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance()
            sensorFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::SensorFeatureFactory.getInstance()
            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS)
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION)
            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS)
            features.addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            features.addDefault(gameFeatureFactory.HEALTH_BARS)
            features.addDefault(gameFeatureFactory.DAMAGE_FLOATERS)
            features.addDefault(gameFeatureFactory.DROPPED_ITEMS)
            features.addDefault(gameFeatureFactory.SOUND)
            features.addDefault(inputFeatureFactory.MULTI_KEY_PRESS)
            features.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            gameConfigurationCentral = ::Org::Allbinary::Game::Configuration::GameConfigurationCentral.getInstance()
            smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
            gameConfigurationCentral.VIBRATION.setDefaultValue(smallIntegerSingletonFactory.getAt(0))
            gameConfigurationCentral.VIBRATION.setDefault()
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue(smallIntegerSingletonFactory.getAt(4))
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault()
            gameConfigurationCentral.SPEED.setDefaultValue(smallIntegerSingletonFactory.getAt(9))
            gameConfigurationCentral.SPEED.setDefault()
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue(smallIntegerSingletonFactory.getAt(0))
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault()
            gameConfigurationCentral.SCALE.setDefaultValue(smallIntegerSingletonFactory.getAt(3))
            gameConfigurationCentral.SCALE.setDefault()
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end
    java_overload :init, 0
    

    def stopAll()
        begin
            ::Org::Allbinary::Media::Audio::Sounds.new(::Org::Allbinary::Media::Audio::EarlySoundsFactory.getInstance()).stopAll()
            ::Org::Allbinary::Media::Audio::Sounds.new(::Org::Allbinary::Media::Audio::GDGameSoundsFactory.getInstance()).stopAll()
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "stopAll", e)
        end
    end
    java_overload :stopAll, 0
    

    def mouseClicked(x, y, button)
    end
    java_overload :mouseClicked, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def mousePressed(x, y, button)
        begin
            @motionRecognizer.processStartMotionEvent(x, y, @DEVICE_ID, button)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "mousePressed", e)
        end
    end
    java_overload :mousePressed, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def mouseReleased(x, y, button)
        begin
            @dragged = false
            @motionRecognizer.processEndMotionEvent(x, y, @DEVICE_ID, button)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "mouseReleased", e)
        end
    end
    java_overload :mouseReleased, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    # Java instance initializer: call this from initialize
    def instance_init
    end
    

    # Java instance initializer: call this from initialize
    def instance_init
    end
    

    def mouseMoved(x, y, button)
        begin
            if @dragged
                @motionRecognizer.processDraggedMotionEvent(x, y, @DEVICE_ID, button)
            else
                @motionRecognizer.processMovedMotionEvent(x, y, @DEVICE_ID, button)
            end
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "mouseMoved", e)
        end
    end
    java_overload :mouseMoved, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def mouseDragged(x, y, button)
        begin
            @dragged = true
            @motionRecognizer.processDraggedMotionEvent(x, y, @DEVICE_ID, button)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "mouseDragged", e)
        end
    end
    java_overload :mouseDragged, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def mouseWheelMoved(x, y, button)
        begin
            @motionRecognizer.processScrolledMotionEvent(x, y, @DEVICE_ID, button)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "mouseWheelMoved", e)
        end
    end
    java_overload :mouseWheelMoved, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module DataPackage; module Resource; autoload :ResourceUtil, "org/allbinary/data/resource/ResourceUtil" unless const_defined?(:ResourceUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GameConfigurationCentral, "org/allbinary/game/configuration/GameConfigurationCentral" unless const_defined?(:GameConfigurationCentral, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeatureFactory, "org/allbinary/game/configuration/feature/GameFeatureFactory" unless const_defined?(:GameFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GraphicsFeatureFactory, "org/allbinary/game/configuration/feature/GraphicsFeatureFactory" unless const_defined?(:GraphicsFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :InputFeatureFactory, "org/allbinary/game/configuration/feature/InputFeatureFactory" unless const_defined?(:InputFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :SensorFeatureFactory, "org/allbinary/game/configuration/feature/SensorFeatureFactory" unless const_defined?(:SensorFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; autoload :AllMotionRecognizer, "org/allbinary/input/motion/AllMotionRecognizer" unless const_defined?(:AllMotionRecognizer, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BasicMotionGesturesHandler, "org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" unless const_defined?(:BasicMotionGesturesHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :GDGameMotionGestureListener, "org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener" unless const_defined?(:GDGameMotionGestureListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureReceiveInterfaceFactory, "org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory" unless const_defined?(:MotionGestureReceiveInterfaceFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :EarlySoundsFactory, "org/allbinary/media/audio/EarlySoundsFactory" unless const_defined?(:EarlySoundsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sounds, "org/allbinary/media/audio/Sounds" unless const_defined?(:Sounds, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Init; autoload :DefaultGameInitializationListener, "org/allbinary/game/init/DefaultGameInitializationListener" unless const_defined?(:DefaultGameInitializationListener, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :GameMotionGestureListener, "org/allbinary/input/motion/gesture/observer/GameMotionGestureListener" unless const_defined?(:GameMotionGestureListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :GDGameClientInformationInterfaceFactory, "org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory" unless const_defined?(:GDGameClientInformationInterfaceFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :GDGameSoundsFactory, "org/allbinary/media/audio/GDGameSoundsFactory" unless const_defined?(:GDGameSoundsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; autoload :GDGameMIDlet, "org/allbinary/game/GDGameMIDlet" unless const_defined?(:GDGameMIDlet, false); end; end; end

