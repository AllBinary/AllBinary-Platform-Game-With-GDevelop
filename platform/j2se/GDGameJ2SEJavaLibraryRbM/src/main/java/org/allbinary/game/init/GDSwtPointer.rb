# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.init

require "java/lang/Object"
require "java/lang/JavaLambda"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDPointer"

module ::Org; module Allbinary; module Game; module Init

class GDSwtPointer < ::Org::Allbinary::Game::Layout::GDPointer
    attr_accessor :tracking

    def jfields_org_allbinary_game_init_GDSwtPointer
        @tracking = false unless instance_variable_defined?(:@tracking)
    end

    def initialize
        super()
        jfields_org_allbinary_game_init_GDSwtPointer
    end
    

    def watchButtons()
        display = ::Org::Eclipse::Swt::Widgets::Display.getDefault()
        if display.isDisposed()
            return
        end
        display.asyncExec(::Java::Lang::JavaLambda.new(lambda do ||
            if @tracking || display.isDisposed()
                return
            end
            @tracking = true
            display.addFilter(::Org::Eclipse::Swt::SWT::MouseDown, ::Java::Lang::JavaLambda.new(lambda do |event|
                self.recordButton(event.button)
            end))
        end))
    end
    java_overload :watchButtons, 0
    

    def updateCursor(show)
        display = ::Org::Eclipse::Swt::Widgets::Display.getDefault()
        if display.isDisposed()
            return
        end
        display.asyncExec(::Java::Lang::JavaLambda.new(lambda do ||
            (display.getShells()).java_for_each do |shell|
                if shell.isDisposed() || shell.getParent() != nil
                    next
                end
                key = GDSwtPointer.java_name
                if show
                    if shell.getData(key).is_a?(::Org::Eclipse::Swt::Graphics::Cursor)
                        shell.setCursor(shell.getData((key).java_text + ".original"))
                    end
                else
                    if !(shell.getData(key).is_a?(::Org::Eclipse::Swt::Graphics::Cursor))
                        image = ::Org::Eclipse::Swt::Graphics::ImageData.new(16, 16, 24, ::Org::Eclipse::Swt::Graphics::PaletteData.new(0xff0000, 0xff00, 0xff))
                        image.alphaData = (Array.new(256, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
                        hidden = ::Org::Eclipse::Swt::Graphics::Cursor.new(display, image, 0, 0)
                        shell.setData(key, hidden)
                        shell.addListener(::Org::Eclipse::Swt::SWT::Dispose, ::Java::Lang::JavaLambda.new(lambda do |event|
                            hidden.dispose()
                        end))
                    end
                    if shell.getCursor() != shell.getData(key)
                        shell.setData((key).java_text + ".original", shell.getCursor())
                        shell.setCursor(shell.getData(key))
                    end
                end
            end
        end))
    end
    java_overload :updateCursor, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
end

module ::Org; module Eclipse; module Swt; autoload :SWT, "org/eclipse/swt/SWT" unless const_defined?(:SWT, false); end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :Cursor, "org/eclipse/swt/graphics/Cursor" unless const_defined?(:Cursor, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :ImageData, "org/eclipse/swt/graphics/ImageData" unless const_defined?(:ImageData, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :PaletteData, "org/eclipse/swt/graphics/PaletteData" unless const_defined?(:PaletteData, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Widgets; autoload :Display, "org/eclipse/swt/widgets/Display" unless const_defined?(:Display, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Widgets; autoload :Shell, "org/eclipse/swt/widgets/Shell" unless const_defined?(:Shell, false); end; end; end; end

end; end; end; end

