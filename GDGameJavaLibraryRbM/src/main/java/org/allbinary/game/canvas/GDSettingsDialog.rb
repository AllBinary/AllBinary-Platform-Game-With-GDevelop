# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Original dialog bounds and labels, shared settings by storage name. 
class GDSettingsDialog
    attr_accessor :pause, :freeze, :save, :closeOnEscape, :title, :storage, :resetLabel, :bounds, :buttons, :rows, :categories, :page, :selection, :first, :previousScale, :lastInput, :changed, :moved, :closed, :clicked
    class Values
        attr_accessor :settings, :active, :client

        def jfields_org_allbinary_game_canvas_GDSettingsDialog_Values
            @settings = ::Java::Util::HashMap.new()
            @active = ""
            @client = nil unless instance_variable_defined?(:@client)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDSettingsDialog_Values
        end
        

        def bind(client)
            @client = client
        end
        

        def clear()
            @settings.clear()
            @active = ""
        end
        

        # throws Exception
        def register(state, dialog, item)
            @active = dialog.storage
            key = (@active).java_text + "/" + (item.id).java_text
            if @settings.containsKey(key)
                return @settings.get(key)
            end
            if dialog.save && !(@active.empty?)
                record = state.load(@active, @client, true)
                if record.has(item.id)
                    entry = record.get(item.id)
                    number = (entry.is_a?(::Org::Json::Me::JSONObject) ? (entry).get("value") : entry)
                    item.assign(JavaSemanticsText.parse_float(number.to_s))
                end
            end
            @settings.put(key, item)
            return item
        end
        

        # throws Exception
        def write(state, dialog, item)
            @active = dialog.storage
            if dialog.save && !(@active.empty?)
                state.storeValue(@active, state.load(@active, @client, false), item.id, item.value, @client)
            end
        end
        

        def number(id)
            key = (@active).java_text + "/" + (id).java_text
            return (@settings.containsKey(key) ? @settings.get(key).value : 0)
        end
        

        def label(id)
            key = (@active).java_text + "/" + (id).java_text
            return (@settings.containsKey(key) ? @settings.get(key).label() : "")
        end
    end
    class Item
        attr_accessor :kind, :id, :low, :high, :step, :initial, :choices, :suffix, :value

        def jfields_org_allbinary_game_canvas_GDSettingsDialog_Item
            @kind = 0 unless instance_variable_defined?(:@kind)
            @id = nil unless instance_variable_defined?(:@id)
            @low = 0.0 unless instance_variable_defined?(:@low)
            @high = 0.0 unless instance_variable_defined?(:@high)
            @step = 0.0 unless instance_variable_defined?(:@step)
            @initial = 0.0 unless instance_variable_defined?(:@initial)
            @choices = nil unless instance_variable_defined?(:@choices)
            @suffix = nil unless instance_variable_defined?(:@suffix)
            @value = 0.0 unless instance_variable_defined?(:@value)
        end
        

        def initialize(kind, id, low, high, step, initial, choices, suffix)
            low = low.to_f
            high = high.to_f
            step = step.to_f
            initial = initial.to_f
            jfields_org_allbinary_game_canvas_GDSettingsDialog_Item
            @kind = kind
            @id = id
            @low = low
            @high = (low).java_max(high)
            @step = (step > 0.0 ? step : 1)
            @initial = initial
            @choices = choices
            @suffix = suffix
            self.assign(initial)
        end
        

        def assign(requested)
            requested = requested.to_f
            snapped = @low + (((requested - @low) / @step).java_round).to_f * @step
            @value = (@low).java_max((@high).java_min(((snapped * 1000000.0).java_round).to_f / 1000000.0))
        end
        

        def label()
            if @kind == GDSettingsDialog::TOGGLE
                return (@value >= 0.5 ? "On" : "Off")
            end
            if @kind == GDSettingsDialog::CHOICE && @choices.length > 0
                return @choices[(@value).java_d2i].trim()
            end
            return (((@value == ((@value).java_d2l).to_f ? ((@value).java_d2l).to_s : (@value).java_text))).java_text + (@suffix).java_text
        end
    end
    class Row
        attr_accessor :item, :caption, :category, :description

        def jfields_org_allbinary_game_canvas_GDSettingsDialog_Row
            @item = nil unless instance_variable_defined?(:@item)
            @caption = nil unless instance_variable_defined?(:@caption)
            @category = nil unless instance_variable_defined?(:@category)
            @description = ""
        end
        

        def initialize(item, caption, category)
            jfields_org_allbinary_game_canvas_GDSettingsDialog_Row
            @item = item
            @caption = caption
            @category = category
        end
    end

    def jfields_org_allbinary_game_canvas_GDSettingsDialog
        @pause = false unless instance_variable_defined?(:@pause)
        @freeze = false unless instance_variable_defined?(:@freeze)
        @save = false unless instance_variable_defined?(:@save)
        @closeOnEscape = false unless instance_variable_defined?(:@closeOnEscape)
        @title = nil unless instance_variable_defined?(:@title)
        @storage = nil unless instance_variable_defined?(:@storage)
        @resetLabel = nil unless instance_variable_defined?(:@resetLabel)
        @bounds = nil unless instance_variable_defined?(:@bounds)
        @buttons = nil unless instance_variable_defined?(:@buttons)
        @rows = ::Java::Util::ArrayList.new()
        @categories = ::Java::Util::ArrayList.new()
        @page = 0 unless instance_variable_defined?(:@page)
        @selection = 0 unless instance_variable_defined?(:@selection)
        @first = 0 unless instance_variable_defined?(:@first)
        @previousScale = 1.0
        @lastInput = -1
        @changed = -1
        @moved = -1
        @closed = -1
        @clicked = ""
    end
    

    def initialize(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons)
        jfields_org_allbinary_game_canvas_GDSettingsDialog
        @pause = pause
        @freeze = freeze
        @save = save
        @closeOnEscape = closeOnEscape
        @title = title
        @storage = storage
        @resetLabel = resetLabel
        @bounds = bounds
        @buttons = buttons
    end
    

    # throws Exception
    def add(state, item, caption, category)
        (@rows).java_for_each do |row|
            if row.item.id.equals(item.id)
                return
            end
        end
        shared = state.dialogs.register(state, self, item)
        @rows.add(Row.new(shared, caption, category))
        if !(@categories.contains(category))
            @categories.add(category)
        end
    end
    

    # throws Exception
    def slider(state, id, label, low, high, initial, step, suffix, group)
        low = low.to_f
        high = high.to_f
        initial = initial.to_f
        step = step.to_f
        self.add(state, Item.new(SLIDER, id, low, high, step, initial, Array.new(0, nil), suffix), label, group)
    end
    

    # throws Exception
    def toggle(state, id, label, on, group)
        self.add(state, Item.new(TOGGLE, id, 0, 1, 1, (on ? 1 : 0), Array.new(0, nil), ""), label, group)
    end
    

    # throws Exception
    def choice(state, id, label, values, initial, group)
        options = values.java_split(",")
        self.add(state, Item.new(CHOICE, id, 0, ((((options.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1, initial, options, ""), label, group)
    end
    

    def describe(id, text)
        (@rows).java_for_each do |row|
            if row.item.id.equals(id)
                row.description = text
            end
        end
    end
    

    def reset(layer)
        @rows.clear()
        @categories.clear()
        @lastInput = -1
        @closed = -1
        @moved = -1
        @changed = -1
        @clicked = ""
        layer.setVisible(false)
    end
    

    def open(state, layer)
        if !(layer.isVisible()) && @freeze
            @previousScale = state.timeScale
            state.timeScale = 0
        end
        if !(@pause)
            state.dialogs.active = @storage
        end
        @page = 0
        @selection = 0
        @first = 0
        @lastInput = state.frameIndex()
        @closed = -1
        @clicked = ""
        layer.setVisible(true)
    end
    

    def close(state, layer)
        if @freeze
            state.timeScale = @previousScale
        end
        @closed = state.frameIndex()
        layer.setVisible(false)
    end
    

    def page()
        return @page
    end
    

    def rowCount()
        return @rows.size()
    end
    

    def wasClosed(frame)
        return @closed == frame
    end
    

    def moved_j1(frame)
        return @moved == frame
    end

    def moved(*java_overload_args)
        return moved_j1(*java_overload_args) if java_overload_args.length == 1
        return @moved if java_overload_args.empty?
        raise ArgumentError, "No method moved takes #{java_overload_args.length} arguments"
    end
    

    def changed_j1(frame)
        return @changed == frame
    end

    def changed(*java_overload_args)
        return changed_j1(*java_overload_args) if java_overload_args.length == 1
        return @changed if java_overload_args.empty?
        raise ArgumentError, "No method changed takes #{java_overload_args.length} arguments"
    end
    

    def clicked_j1(name)
        return !(name.empty?) && @clicked.casecmp?(name)
    end

    def clicked(*java_overload_args)
        return clicked_j1(*java_overload_args) if java_overload_args.length == 1
        return @clicked if java_overload_args.empty?
        raise ArgumentError, "No method clicked takes #{java_overload_args.length} arguments"
    end
    

    def count()
        if @pause
            return @buttons.length
        end
        if @categories.isEmpty()
            return 0
        end
        count = 0
        category = @categories.get(@page)
        (@rows).java_for_each do |row|
            if row.category.equals(category)
                count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return count
    end
    

    def row(index)
        category = @categories.get(@page)
        current = 0
        (@rows).java_for_each do |row|
            if row.category.equals(category) && (jp = current; current = ((((current + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp) == index
                return row
            end
        end
        raise ::Java::Lang::IndexOutOfBoundsException.new("Settings row " + (index).to_s)
    end
    

    def capacity()
        if @pause
            return @buttons.length
        end
        return [1, ((((((@bounds[22] + @bounds[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv((((((@bounds[6] + @bounds[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))].max
    end
    

    def top(index)
        return ((((@bounds[4] + (index - @first) * (@bounds[6] + @bounds[2])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def self.contains(bounds, offset, x, y)
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < ((((bounds[offset] + bounds[offset + 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && y < ((((bounds[offset + 1] + bounds[offset + 3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    # throws Exception
    def adjust(state, item, desired)
        desired = desired.to_f
        previous = item.value
        item.assign(desired)
        if previous != item.value
            @changed = state.frameIndex()
            state.dialogs.write(state, self, item)
        end
    end
    

    def select(state, index)
        if @selection != index
            @moved = state.frameIndex()
        end
        @selection = index
        @first = [0, [@first, index].min].max
        if index >= ((((@first + self.capacity()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @first = ((((index - self.capacity() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    # throws Exception
    def input(state, layer)
        frame = state.frameIndex()
        if @lastInput == frame
            return
        end
        @lastInput = frame
        @clicked = ""
        if !(layer.isVisible())
            return
        end
        px = state.dialogCoordinate(layer, true)
        py = state.dialogCoordinate(layer, false)
        if (@closeOnEscape && state.justPressed("Escape")) || (!(@pause) && GDSettingsDialog.contains(@bounds, 11, px, py))
            self.close(state, layer)
            return
        end
        if !(@pause)
            if GDSettingsDialog.contains(@bounds, 15, px, py)
                (@rows).java_for_each do |row|
                    self.adjust(state, row.item, row.item.initial)
                end
                return
            end
            if @categories.size() > 1 && py >= @bounds[8] && py < ((((@bounds[8] + @bounds[10]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && px >= @bounds[7]
                requested = ((((((px - @bounds[7]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv((((((@bounds[9] + @bounds[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if requested < @categories.size() && requested != @page
                    @page = requested
                    @first = 0
                    @selection = 0
                    @moved = frame
                end
                return
            end
        end
        count = self.count()
        if count == 0
            return
        end
        if state.justPressed("Up") || state.justPressed("w")
            self.select(state, ((((((@selection + count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(count))
        end
        if state.justPressed("Down") || state.justPressed("s")
            self.select(state, ((((((@selection + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(count))
        end
        left = @bounds[3]
        width = @bounds[5]
        hit = false
        if px >= left && px < ((((left + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            i = @first
            while i < [count, ((((@first + self.capacity()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                if py >= self.top(i) && py < ((((self.top(i) + @bounds[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    self.select(state, i)
                    hit = true
                    break
                end
                i += 1
            end
        end
        confirm = state.justPressed("Return") || state.justPressed("Space")
        if @pause
            if hit || confirm
                @clicked = @buttons[@selection]
                self.close(state, layer)
            end
            return
        end
        previous = state.justPressed("Left") || state.justPressed("a")
        next_ = state.justPressed("Right") || state.justPressed("d")
        if !(hit) && !(previous) && !(next_) && !(confirm)
            return
        end
        item = self.row(@selection).item
        if item.kind == TOGGLE
            self.adjust(state, item, (item.value >= 0.5 ? 0 : 1))
        elsif item.kind == CHOICE
            step = (previous || hit && px < ((((left + (((((width * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) ? -1 : 1)
            size = item.choices.length
            if size > 0
                self.adjust(state, item, (((((((item.value).java_d2i + size + step) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(size))
            end
        elsif hit
            sliderLeft = ((((left + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            fraction = ((((((px - sliderLeft) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / ([1, (((((width).java_div(2) - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max).to_f
            self.adjust(state, item, item.low + (item.high - item.low) * (0).java_max((1).java_min(fraction)))
        elsif !(confirm)
            self.adjust(state, item, item.value + ((previous ? -item.step : item.step)))
        end
    end
    

    def self.box(g, left, top, w, h, color)
        if w <= 0 || h <= 0
            return
        end
        g.setColor((0xff000000 - 0x100000000) | color)
        if w < 12 || h < 12
            g.fillRect(left, top, w, h)
            return
        end
        g.fillRect(left, ((((top + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w, ((((h - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        g.fillRect(((((left + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2)
        g.fillRect(((((left + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + h - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2)
        g.fillRect(((((left + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
        g.fillRect(((((left + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + h - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
        g.fillRect(((((left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top, ((((w - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
        g.fillRect(((((left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + h - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
    end
    

    def self.text(g, label, left, middle, color)
        g.setColor((0xff000000 - 0x100000000) | color)
        g.drawString(label, left, middle - (g.getFont().getHeight()).java_div(2), ::Javax::Microedition::Lcdui::Graphics::TOP | ::Javax::Microedition::Lcdui::Graphics::LEFT)
    end
    

    def self.center(g, label, x, middle)
        GDSettingsDialog.text(g, label, x - (g.getFont().stringWidth(label)).java_div(2), middle, 0xffffff)
    end
    

    def paint(graphics, x, y)
        original = graphics.getFont()
        color = graphics.getColor()
        width = @bounds[0]
        height = @bounds[1]
        accent = (@pause ? 0x9959ba : 0x316eaf)
        begin
            GDSettingsDialog.box(graphics, ((((x + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((width - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((height - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x172640)
            graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 30))
            GDSettingsDialog.center(graphics, @title, ((((x + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 58) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 22))
            if !(@pause)
                GDSettingsDialog.box(graphics, ((((x + @bounds[11]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[12]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @bounds[13], @bounds[14], 0x953a64)
                GDSettingsDialog.center(graphics, "X", ((((x + @bounds[11] + (@bounds[13]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[12] + (@bounds[14]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if @categories.size() > 1
                    i = 0
                    while i < @categories.size()
                        left = ((((x + @bounds[7] + i * (@bounds[9] + @bounds[2])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.box(graphics, left, ((((y + @bounds[8]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @bounds[9], @bounds[10], (i == @page ? accent : 0x324763))
                        GDSettingsDialog.center(graphics, @categories.get(i), ((((left + (@bounds[9]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[8] + (@bounds[10]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        i += 1
                    end
                end
                GDSettingsDialog.box(graphics, ((((x + @bounds[15]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[16]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @bounds[17], @bounds[18], 0x804666)
                GDSettingsDialog.center(graphics, @resetLabel, ((((x + @bounds[15] + (@bounds[17]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[16] + (@bounds[18]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if self.count() > 0 && !(self.row(@selection).description.isEmpty()) && width > 700
                    graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_PLAIN, 18))
                    GDSettingsDialog.text(graphics, self.row(@selection).description, ((((x + @bounds[15] + @bounds[17] + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[16] + (@bounds[18]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xbbcde4)
                    graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 22))
                end
            end
            left = ((((x + @bounds[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            w = @bounds[5]
            h = @bounds[6]
            i = @first
            while i < [self.count(), ((((@first + self.capacity()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                top = ((((y + self.top(i)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                middle = ((((top + (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, left, top, w, h, (i == @selection ? accent : 0x2a415e))
                if @pause
                    GDSettingsDialog.center(graphics, @buttons[i], ((((left + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                else
                    row = self.row(i)
                    item = row.item
                    GDSettingsDialog.text(graphics, row.caption, ((((left + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle, 0xffffff)
                    if item.kind == SLIDER
                        track = ((((left + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        range = (((((w).java_div(2) - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        fill = ((((((range).to_f * (item.value - item.low) / (0.000001).java_max(item.high - item.low)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.box(graphics, track, ((((middle - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), range, 8, 0x101c2b)
                        if fill > 0
                            GDSettingsDialog.box(graphics, track, ((((middle - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), fill, 8, 0x88d9ed)
                        end
                        graphics.setColor((0xffffffff - 0x100000000))
                        graphics.fillArc(((((track + fill - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((middle - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 16, 16, 0, 360)
                        GDSettingsDialog.center(graphics, item.label(), ((((left + w - 51) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                    elsif item.kind == TOGGLE
                        GDSettingsDialog.box(graphics, ((((left + w - 108) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 90, ((((h - 28) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (item.value >= 0.5 ? 0x267958 : 0x536079))
                        GDSettingsDialog.center(graphics, item.label(), ((((left + w - 63) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                    else
                        GDSettingsDialog.center(graphics, "<  " + (item.label()).java_text + "  >", ((((left + (((((3 * w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                    end
                end
                i += 1
            end
        ensure
            graphics.setFont(original)
            graphics.setColor(color)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:SLIDER, 0)
        const_set(:TOGGLE, 1)
        const_set(:CHOICE, 2)
        begin
            const_set(:EMPTY, GDSettingsDialog.new(false, false, false, false, "", "", "", (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, Array.new(0, nil)))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY, :SLIDER, :TOGGLE, :CHOICE].include?(name)
            GDSettingsDialog.java_static_fields
            return GDSettingsDialog.const_get(name, false) if GDSettingsDialog.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

begin
    GDSettingsDialog.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

