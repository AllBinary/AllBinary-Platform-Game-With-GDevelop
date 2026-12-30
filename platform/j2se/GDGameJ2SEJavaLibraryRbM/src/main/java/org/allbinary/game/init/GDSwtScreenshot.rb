# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.init

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/nio/file/Files"
# require "java/nio/file/Path"
# require "java/nio/file/Paths"
require "org/allbinary/game/layout/GDScreenshot"

module ::Org; module Allbinary; module Game; module Init

class GDSwtScreenshot < ::Org::Allbinary::Game::Layout::GDScreenshot
    

    # throws Exception
    def save(filename)
        target = Paths.get(filename).toAbsolutePath().normalize()
        display = ::Org::Eclipse::Swt::Widgets::Display.getDefault()
        loader = ::Org::Eclipse::Swt::Graphics::ImageLoader.new()
        display.syncExec(Class.new(::Java::Lang::Runnable.is_a?(Class) ? ::Java::Lang::Runnable : Object) do
            include(::Java::Lang::Runnable) unless ::Java::Lang::Runnable.is_a?(Class)
            

            define_method(:run) do ||
                device = ::Org::Microemu::Device::DeviceFactory.getDevice().getDeviceDisplay()
                frame = device.getDisplayImage()
                if frame == nil || frame.image.isDisposed()
                    raise ::Java::Lang::IllegalStateException.new("No game frame available")
                end
                loader.data = [frame.image.getImageData()]
            end
            java_overload :run, 0
        end.new())
        Files.createDirectories(target.getParent())
        loader.save(target.to_s, ::Org::Eclipse::Swt::SWT::IMAGE_PNG)
    end
    java_overload :save, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
end

module ::Org; module Eclipse; module Swt; autoload :SWT, "org/eclipse/swt/SWT" unless const_defined?(:SWT, false); end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :ImageData, "org/eclipse/swt/graphics/ImageData" unless const_defined?(:ImageData, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :ImageLoader, "org/eclipse/swt/graphics/ImageLoader" unless const_defined?(:ImageLoader, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Widgets; autoload :Display, "org/eclipse/swt/widgets/Display" unless const_defined?(:Display, false); end; end; end; end
module ::Org; module Microemu; module Device; autoload :DeviceFactory, "org/microemu/device/DeviceFactory" unless const_defined?(:DeviceFactory, false); end; end; end
module ::Org; module Microemu; module Device; module Swt; autoload :SwtDeviceDisplay, "org/microemu/device/swt/SwtDeviceDisplay" unless const_defined?(:SwtDeviceDisplay, false); end; end; end; end
module ::Org; module Microemu; module Device; module Swt; autoload :SwtMutableImage, "org/microemu/device/swt/SwtMutableImage" unless const_defined?(:SwtMutableImage, false); end; end; end; end
require "java/lang/Runnable"

end; end; end; end

