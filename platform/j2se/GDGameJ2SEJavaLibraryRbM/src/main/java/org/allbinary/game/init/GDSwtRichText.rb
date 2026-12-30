# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.init

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/lang/JavaString"
# require "java/awt/BasicStroke"
# require "java/awt/Color"
# require "java/awt/Font"
# require "java/awt/Graphics2D"
# require "java/awt/RenderingHints"
# require "java/awt/Shape"
# require "java/awt/font/FontRenderContext"
# require "java/awt/font/LineBreakMeasurer"
# require "java/awt/font/TextAttribute"
# require "java/awt/font/TextLayout"
# require "java/awt/geom/AffineTransform"
# require "java/awt/image/BufferedImage"
# require "java/awt/image/DataBufferInt"
# require "java/text/AttributedString"
# require "java/util/Locale"
# require "java/util/Objects"
require "org/allbinary/game/layer/GDRichText"

module ::Org; module Allbinary; module Game; module Init

# Lay out styled labels into transparent pixels for the existing game graphics surface. 
class GDSwtRichText < ::Org::Allbinary::Game::Layer::GDRichText::Renderer
    attr_accessor :cache
    class Span
        attr_accessor :begin, :end, :style, :size, :color, :outline, :shadow, :spacing, :family
        alias_method :begin_, :begin
        alias_method :begin_=, :begin=
        alias_method :end_, :end
        alias_method :end_=, :end=

        def jfields_org_allbinary_game_init_GDSwtRichText_Span
            @begin = 0 unless instance_variable_defined?(:@begin)
            @end = 0 unless instance_variable_defined?(:@end)
            @style = 0 unless instance_variable_defined?(:@style)
            @size = 0 unless instance_variable_defined?(:@size)
            @color = 0 unless instance_variable_defined?(:@color)
            @outline = 0 unless instance_variable_defined?(:@outline)
            @shadow = 0 unless instance_variable_defined?(:@shadow)
            @spacing = 0.0 unless instance_variable_defined?(:@spacing)
            @family = nil unless instance_variable_defined?(:@family)
        end

        def initialize(*args)
            case args.length
            when 1 then jnew_org_allbinary_game_init_GDSwtRichText_Span_1(*args)
            else raise ArgumentError, "No constructor of Span takes #{args.length} arguments"
            end
        end

        def jnew_org_allbinary_game_init_GDSwtRichText_Span_1(*java_overload_args)
            java_m = 0
            java_n = 0
            (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDRichText))
            (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(Span))
            if java_n > 1
                java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :jnew_org_allbinary_game_init_GDSwtRichText_Span_1, java_overload_args) do
                    java_p = nil
                    java_p = JavaOverloadPick.better(java_p, 1, [::Org::Allbinary::Game::Layer::GDRichText]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDRichText))
                    java_p = JavaOverloadPick.better(java_p, 2, [Span]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(Span))
                    java_p[0]
                end
            end
            return jnew_org_allbinary_game_init_GDSwtRichText_Span_1_1(*java_overload_args) if java_m == 1
            return jnew_org_allbinary_game_init_GDSwtRichText_Span_1_2(*java_overload_args) if java_m == 2
            return jnew_org_allbinary_game_init_GDSwtRichText_Span_1_2(*java_overload_args)
        end
        

        def jnew_org_allbinary_game_init_GDSwtRichText_Span_1_1(base)
            jfields_org_allbinary_game_init_GDSwtRichText_Span
            @size = base.size
            @color = base.color
            @outline = (base.outlineWidth > 0 ? base.outline : -1)
            @shadow = (base.shadow ? base.shadowColor : -1)
            @family = base.family
        end
        

        def jnew_org_allbinary_game_init_GDSwtRichText_Span_1_2(source)
            jfields_org_allbinary_game_init_GDSwtRichText_Span
            @style = source.style
            @size = source.size
            @family = source.family
            @color = source.color
            @spacing = source.spacing
            @outline = source.outline
            @shadow = source.shadow
        end
        

        def self.color(value)
            case value.downcase
            when "red"
                    return 0xff0000
            when "blue"
                    return 0x0000ff
            when "green"
                    return 0x008000
            when "yellow"
                    return 0xffff00
            when "white"
                    return 0xffffff
            when "black"
                    return 0
            else
                    return ::Org::Allbinary::Game::Layer::GDRichText.rgb(value)
            end
        end
        

        def apply(tag)
            equal = tag.indexOf("=")
            token = (equal < 0 ? tag : tag[0...equal])
            value = tag[((((equal + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
            begin
                case token
                when "b"
                        @style |= Font::BOLD
                        
                when "i"
                        @style |= Font::ITALIC
                        
                when "color"
                        @color = Span.color(value)
                        
                when "outline"
                        @outline = Span.color(value)
                        
                when "shadow"
                        @shadow = Span.color(value)
                        
                when "font"
                        @family = ("times".casecmp?(value) ? "Serif" : value)
                        
                when "size"
                        @size = [512, [1, JavaSemanticsText.parse_int(value, 10, 32)].max].min
                        
                when "spacing"
                        @spacing = JavaSemanticsText.parse_float(value) / ([1, @size].max).to_f
                        
                else
                        return false
                end
                return true
            rescue ::Java::Lang::JavaIllegalArgumentCatch => invalid
                return false
            end
        end
        

        def attribute(text)
            font = Font.new(@family, @style, @size)
            text.addAttribute(TextAttribute::FAMILY, font.getFamily(), @begin, @end)
            text.addAttribute(TextAttribute::SIZE, (@size).to_f, @begin, @end)
            text.addAttribute(TextAttribute::FOREGROUND, Color.new(@color), @begin, @end)
            if font.isBold()
                text.addAttribute(TextAttribute::WEIGHT, TextAttribute::WEIGHT_BOLD, @begin, @end)
            end
            if font.isItalic()
                text.addAttribute(TextAttribute::POSTURE, TextAttribute::POSTURE_OBLIQUE, @begin, @end)
            end
            if @spacing != 0.0
                text.addAttribute(TextAttribute::TRACKING, @spacing, @begin, @end)
            end
        end
    end
    class Line
        attr_accessor :layout, :start, :baseline

        def jfields_org_allbinary_game_init_GDSwtRichText_Line
            @layout = nil unless instance_variable_defined?(:@layout)
            @start = 0 unless instance_variable_defined?(:@start)
            @baseline = 0 unless instance_variable_defined?(:@baseline)
        end
        

        def initialize(layout, start, baseline)
            jfields_org_allbinary_game_init_GDSwtRichText_Line
            @layout = layout
            @start = start
            @baseline = baseline
        end
    end
    class Frame
        attr_accessor :source, :signature, :width, :height, :pixels

        def jfields_org_allbinary_game_init_GDSwtRichText_Frame
            @source = nil unless instance_variable_defined?(:@source)
            @signature = 0 unless instance_variable_defined?(:@signature)
            @width = 0 unless instance_variable_defined?(:@width)
            @height = 0 unless instance_variable_defined?(:@height)
            @pixels = nil unless instance_variable_defined?(:@pixels)
        end
        

        def initialize(style, source, signature)
            jfields_org_allbinary_game_init_GDSwtRichText_Frame
            @source = source
            @signature = signature
            spans = ::Java::Util::ArrayList.new()
            plain = GDSwtRichText.parse(source, style, spans)
            style.drawnStyles = spans.size()
            text = AttributedString.new((plain.isEmpty() ? " " : plain))
            (spans).java_for_each do |span|
                span.attribute(text)
            end
            if plain.isEmpty()
                text.addAttribute(TextAttribute::FONT, Font.new(style.family, Font::PLAIN, style.size))
            end
            lines = ::Java::Util::ArrayList.new()
            measure = LineBreakMeasurer.new(text.getIterator(), GDSwtRichText::CONTEXT)
            top = 2
            widest = 1
            widthLimit = (style.wrap > 0 ? (style.wrap).java_min(4096) : 4096)
            while measure.getPosition() < plain.length() && top < 4096
                first = measure.getPosition()
                if plain.charAt(first) == "\n"
                    measure.setPosition(((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    top = ((((top + style.size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    next
                end
                next_ = plain.indexOf("\n", first)
                layout = measure.nextLayout(widthLimit, (next_ < 0 ? plain.length() : next_), false)
                top = ((((top + ((layout.getAscent()).ceil).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                lines.add(Line.new(layout, first, top))
                widest = [widest, ((layout.getAdvance()).ceil).java_d2i].max
                top = ((((top + ((layout.getDescent() + layout.getLeading()).ceil).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if next_ == measure.getPosition()
                    measure.setPosition(((((next_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                end
            end
            style.drawnLines = lines.size()
            @width = [4104, ((((((style.wrap > 0 ? widthLimit : widest)) + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            @height = [4104, ((((top + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            image = BufferedImage.new(@width, @height, BufferedImage::TYPE_INT_ARGB)
            g = image.createGraphics()
            begin
                g.setRenderingHint(RenderingHints::KEY_ANTIALIASING, RenderingHints::VALUE_ANTIALIAS_ON)
                g.setRenderingHint(RenderingHints::KEY_TEXT_ANTIALIASING, RenderingHints::VALUE_TEXT_ANTIALIAS_ON)
                (lines).java_for_each do |line|
                    layout = line.layout
                    spare = ((((@width - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layout.getAdvance()
                    x = 2.0 + ((("center" == style.align) ? spare / 2.0 : (("right" == style.align) ? spare : 0)))
                    position = AffineTransform.getTranslateInstance(x, line.baseline)
                    (spans).java_for_each do |span|
                        if span.shadow < 0 && span.outline < 0
                            next
                        end
                        start = [0, ((((span.begin_ - line.start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                        end_ = (layout.getCharacterCount()).java_min(((((span.end_ - line.start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if start >= end_
                            next
                        end
                        glyphs = layout.getOutline(position)
                        selection = position.createTransformedShape(layout.getLogicalHighlightShape(start, end_))
                        g.setClip(selection)
                        if span.shadow >= 0
                            distance = (style.markup ? 2 : style.distance)
                            angle = (style.markup ? (Math::PI).java_div(4) : ((style.direction) * Math::PI / 180))
                            shadow = AffineTransform.getTranslateInstance((distance).to_f * Math.cos(angle), (distance).to_f * Math.sin(angle))
                            g.setColor(Color.new(span.shadow))
                            g.fill(shadow.createTransformedShape(glyphs))
                        end
                        if span.outline >= 0
                            g.setColor(Color.new(span.outline))
                            g.setStroke(BasicStroke.new((1).java_max(style.outlineWidth) * 2.0))
                            g.draw(glyphs)
                        end
                        g.setClip(nil)
                    end
                    layout.draw(g, x, line.baseline)
                end
            ensure
                g.dispose()
            end
            @pixels = (image.getRaster().getDataBuffer()).getData()
        end
    end

    def jfields_org_allbinary_game_init_GDSwtRichText
        @cache = ::Java::Util::WeakHashMap.new()
    end

    def initialize
        super()
        jfields_org_allbinary_game_init_GDSwtRichText
    end
    

    def self.parse(source, base, spans)
        stack = ::Java::Util::ArrayList.new()
        plain = ::Java::Lang::StringBuilder.new()
        current = Span.new(base)
        i = 0
        while i < source.length()
            ch = source.charAt(i)
            if base.markup && ch == "["
                end_ = source.indexOf("]", ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if end_ > i
                    tag = source.substring(((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end_)
                    close = tag.start_with?("/") && !(stack.isEmpty())
                    next_ = (close ? Span.new(stack.get(((((stack.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) : Span.new(current))
                    if close || next_.apply(tag)
                        current.end_ = plain.length()
                        if current.end_ > current.begin_
                            spans.add(current)
                        end
                        if close
                            stack.remove(((((stack.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        else
                            stack.add(current)
                        end
                        current = next_
                        current.begin_ = plain.length()
                        i = end_
                        i += 1; next
                    end
                end
            end
            if ch != "\r"
                plain.append(ch)
            end
            i += 1
        end
        current.end_ = plain.length()
        if current.end_ > current.begin_
            spans.add(current)
        end
        return plain.to_s
    end
    

    def paint(style, graphics, layer, x, y)
        content = layer.Text()
        signature = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
        frame = @cache.get(style)
        if frame == nil || frame.signature != signature || !(frame.source.equals(content))
            frame = Frame.new(style, content, signature)
            @cache.put(style, frame)
            layer.setTextGeometry(frame.width, frame.height)
        end
        alpha = [255, [0, ((layer.gdObject.opacity).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })].max].min
        if alpha > 0
            pixels = nil
            if alpha == 255
                pixels = frame.pixels
            else
                pixels = (Array.new(frame.pixels.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                i = 0
                while i < pixels.length
                    rgba = frame.pixels[i]
                    pixels[i] = (((((((((((((((rgba) & 0xFFFFFFFF) >> ((24) & 31)) * alpha) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(255))) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (rgba & 0xffffff)
                    i += 1
                end
            end
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true)
        end
        return true
    end
    java_overload :paint, 5, -> { [::Org::Allbinary::Game::Layer::GDRichText, ::Javax::Microedition::Lcdui::Graphics, ::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDRichText)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Javax::Microedition::Lcdui::Graphics)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:CONTEXT, FontRenderContext.new(AffineTransform.new(), true, true))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:CONTEXT].include?(name)
            GDSwtRichText.java_static_fields
            return GDSwtRichText.const_get(name, false) if GDSwtRichText.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end

begin
    GDSwtRichText.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

