# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# An in-memory inventory and dialog for game tokens, with no payment or network API. 
class GDShopDialog
    attr_accessor :items, :groups, :byId, :equipped, :balances, :icons, :bounds, :title, :counter, :autoEquip, :page, :offset, :amount, :last, :closed, :bought, :failure
    class Item
        attr_accessor :id, :title, :description, :icon, :category, :base, :currency, :lockReason, :multiplier, :level, :max, :equip, :locked

        def jfields_org_allbinary_game_canvas_GDShopDialog_Item
            @id = nil unless instance_variable_defined?(:@id)
            @title = nil unless instance_variable_defined?(:@title)
            @description = nil unless instance_variable_defined?(:@description)
            @icon = nil unless instance_variable_defined?(:@icon)
            @category = nil unless instance_variable_defined?(:@category)
            @base = 0 unless instance_variable_defined?(:@base)
            @currency = "Coins"
            @lockReason = ""
            @multiplier = 1.0
            @level = 0 unless instance_variable_defined?(:@level)
            @max = 1
            @equip = false unless instance_variable_defined?(:@equip)
            @locked = false unless instance_variable_defined?(:@locked)
        end
        

        def initialize(id, title, description, price, icon, category)
            jfields_org_allbinary_game_canvas_GDShopDialog_Item
            @id = id
            @title = title
            @description = description
            @base = [0, price].max
            @icon = icon
            @category = category
        end
        

        def price()
            return (((([2147483647, ((@base).to_f * ((@multiplier) ** (@level))).java_round].min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        

        def maxed()
            return @max > 0 && @level >= @max
        end
    end

    def jfields_org_allbinary_game_canvas_GDShopDialog
        @items = ::Java::Util::ArrayList.new()
        @groups = ::Java::Util::ArrayList.new()
        @byId = ::Java::Util::HashMap.new()
        @equipped = ::Java::Util::HashMap.new()
        @balances = ::Java::Util::HashMap.new()
        @icons = ::Java::Util::HashMap.new()
        @bounds = nil unless instance_variable_defined?(:@bounds)
        @title = nil unless instance_variable_defined?(:@title)
        @counter = false unless instance_variable_defined?(:@counter)
        @autoEquip = false unless instance_variable_defined?(:@autoEquip)
        @page = 0 unless instance_variable_defined?(:@page)
        @offset = 0 unless instance_variable_defined?(:@offset)
        @amount = 0 unless instance_variable_defined?(:@amount)
        @last = -1
        @closed = -1
        @bought = ""
        @failure = ""
    end
    

    def initialize(title, counter, autoEquip, bounds)
        jfields_org_allbinary_game_canvas_GDShopDialog
        @title = title
        @counter = counter
        @autoEquip = autoEquip
        @bounds = bounds
    end
    

    def icon(key, texture)
        @icons.put(key, texture)
    end
    

    def money_j1(currency)
        return @balances.getOrDefault(currency, 0)
    end
    

    def amount_j0()
        return @amount
    end
    

    def count()
        return @items.size()
    end
    

    def level(id)
        return (@byId.containsKey(id) ? @byId.get(id).level : 0)
    end
    

    def image(id)
        return (@byId.containsKey(id) ? @byId.get(id).icon : "")
    end
    

    def equipped_j1(group)
        return @equipped.getOrDefault(group, "")
    end

    def equipped(*java_overload_args)
        return equipped_j1(*java_overload_args) if java_overload_args.length == 1
        return @equipped if java_overload_args.empty?
        raise ArgumentError, "No method equipped takes #{java_overload_args.length} arguments"
    end
    

    def failure()
        return @failure
    end
    

    def bought()
        return @bought
    end
    

    def closed_j1(frame)
        return @closed == frame
    end

    def closed(*java_overload_args)
        return closed_j1(*java_overload_args) if java_overload_args.length == 1
        return @closed if java_overload_args.empty?
        raise ArgumentError, "No method closed takes #{java_overload_args.length} arguments"
    end
    

    def known(id)
        return @byId.containsKey(id)
    end
    

    def item(id)
        return @byId.get(id)
    end
    

    def money_j2(currency, total)
        @balances.put(currency, [0, total].max)
    end

    def money(*java_overload_args)
        return money_j1(*java_overload_args) if java_overload_args.length == 1
        return money_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method money takes #{java_overload_args.length} arguments"
    end
    

    def amount_j1(total)
        @amount = [0, total].max
    end

    def amount(*java_overload_args)
        return amount_j0(*java_overload_args) if java_overload_args.length == 0
        return amount_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method amount takes #{java_overload_args.length} arguments"
    end
    

    def reset(layer)
        @items.clear()
        @groups.clear()
        @byId.clear()
        @equipped.clear()
        @balances.clear()
        @amount = 0
        @closed = -1
        @last = -1
        @bought = ""
        @failure = ""
        layer.setVisible(@counter)
    end
    

    def add(id, title, description, price, icon, category)
        if id.empty? || @byId.containsKey(id)
            return
        end
        item = Item.new(id, title, description, price, icon, category)
        @items.add(item)
        @byId.put(id, item)
        if !(@groups.contains(category))
            @groups.add(category)
        end
    end
    

    def equip(item)
        if item.equip && item.level > 0
            @equipped.put(item.category, item.id)
        end
    end
    

    # throws Exception
    def save()
        data = ::Org::Json::Me::JSONObject.new()
        (@items).java_for_each do |item|
            if item.level <= 0
                next
            end
            state = ::Org::Json::Me::JSONObject.new()
            state.put("level", item.level)
            state.put("equipped", item.id.equals(self.equipped(item.category)))
            data.put(item.id, state)
        end
        return data.to_s
    end
    

    # throws Exception
    def load(saved)
        if saved.empty?
            return
        end
        data = ::Org::Json::Me::JSONObject.new(saved)
        (@items).java_for_each do |item|
            if !(data.has(item.id))
                next
            end
            fields = data.getJSONObject(item.id)
            item.level = (0).java_max(fields.getInt("level"))
            if fields.getBoolean("equipped")
                self.equip(item)
            end
        end
    end
    

    def open(layer, frame)
        @page = 0
        @offset = 0
        @bought = ""
        @failure = ""
        @last = frame
        @closed = -1
        layer.setVisible(true)
    end
    

    def spendTokens(item)
        if item.locked
            @failure = "Locked"
            return
        end
        if item.maxed()
            if item.equip
                self.equip(item)
            else
                @failure = "MaxLevel"
            end
            return
        end
        funds = self.money(item.currency)
        price = item.price()
        if funds < price
            @failure = "NotEnoughMoney"
            return
        end
        self.money(item.currency, ((((funds - price) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        item.level = ((((item.level + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @autoEquip
            self.equip(item)
        end
        @bought = item.id
    end
    

    def current(item)
        return @groups.isEmpty() || @groups.get(@page).equals(item.category)
    end
    

    def columns()
        return [1, @bounds[2]].max
    end
    

    def rowHeight()
        return (self.columns() > 1 ? [@bounds[8], ((((((@bounds[20] - @bounds[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)].min : @bounds[8])
    end
    

    def capacity()
        return ((((self.columns() * [1, ((((((@bounds[20] + @bounds[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv((((((self.rowHeight() + @bounds[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))].max) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def left(index)
        return ((((@bounds[5] + (index).java_rem(self.columns()) * (@bounds[7] + @bounds[4])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def top(index)
        return ((((@bounds[6] + (index).java_idiv(self.columns()) * (self.rowHeight() + @bounds[3])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def visibleCount()
        size = 0
        (@items).java_for_each do |item|
            if self.current(item)
                size = ((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return size
    end
    

    def input(state, layer)
        if @counter || @last == state.frameIndex()
            return
        end
        @last = state.frameIndex()
        @bought = ""
        @failure = ""
        if !(layer.isVisible())
            return
        end
        x = state.dialogCoordinate(layer, true)
        y = state.dialogCoordinate(layer, false)
        if state.justPressed("Escape") || (x >= @bounds[13] && x < ((((@bounds[13] + @bounds[15]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && y >= @bounds[14] && y < ((((@bounds[14] + @bounds[16]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @closed = @last
            layer.setVisible(false)
            return
        end
        if @groups.size() > 1 && x >= @bounds[9] && y >= @bounds[10] && y < ((((@bounds[10] + @bounds[12]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            tab = ((((((x - @bounds[9]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv((((((@bounds[11] + @bounds[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if tab < @groups.size()
                @page = tab
                @offset = 0
            end
            return
        end
        size = self.visibleCount()
        if size > self.capacity()
            edge = x >= ((((@bounds[0] - 66) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && x < @bounds[0] && y >= @bounds[6]
            if state.justPressed("Up") || (edge && y < (@bounds[1]).java_div(2))
                @offset = [0, ((((@offset - self.columns()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                return
            end
            if state.justPressed("Down") || edge
                if ((((@offset + self.capacity()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < size
                    @offset = ((((@offset + self.columns()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                return
            end
        end
        if x < 0 || y < 0
            return
        end
        available = 0
        (@items).java_for_each do |item|
            if !(self.current(item))
                next
            end
            index = (((((jp = available; available = ((((available + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp) - @offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if index < 0
                next
            end
            if index >= self.capacity()
                break
            end
            left = self.left(index)
            top = self.top(index)
            if x >= left && x < ((((left + @bounds[7]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && y >= top && y < ((((top + self.rowHeight()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self.spendTokens(item)
                return
            end
        end
    end
    

    def glyph(g, key, x, y, size)
        if @icons.containsKey(key)
            @icons.get(key)[0].draw(g, x, y, 0, size, size)
        end
    end
    

    def paintRow(g, item, left, top)
        w = @bounds[7]
        h = self.rowHeight()
        GDSettingsDialog.box(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e))
        state = (item.locked ? item.lockReason : (item.maxed() ? ((item.id.equals(self.equipped(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : (item.price()).to_s + " " + (item.currency).java_text))
        if self.columns() == 1
            self.glyph(g, item.icon, ((((left + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + ((((((h - 54) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 54)
            GDSettingsDialog.text(g, (item.title).java_text + (((item.max > 1 ? "   " + (item.level).to_s + "/" + (item.max).to_s : ""))).java_text, ((((left + 86) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (h).java_div(3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
            GDSettingsDialog.text(g, item.description, ((((left + 86) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (((((2 * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x99c4ef)
            GDSettingsDialog.box(g, ((((left + w - 177) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 158, ((((h - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (item.locked ? 0x7e4863 : 0x1b7260))
            GDSettingsDialog.center(g, state, ((((left + w - 98) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        else
            center = ((((left + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.glyph(g, item.icon, ((((center - 40) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 22) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 80)
            GDSettingsDialog.center(g, item.title, center, ((((top + 122) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            GDSettingsDialog.box(g, ((((left + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + h - 63) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 50, 0x1b7260)
            GDSettingsDialog.center(g, state, center, ((((top + h - 38) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
    end
    

    def self.paintNotice(g, x, y, message)
        font = g.getFont()
        color = g.getColor()
        begin
            g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 26))
            w = g.getFont().stringWidth(message) + 22
            GDSettingsDialog.box(g, ((((x - (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y - 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w, 40, 0x18354e)
            GDSettingsDialog.center(g, message, x, y)
        ensure
            g.setFont(font)
            g.setColor(color)
        end
    end
    

    def paint(g, x, y)
        original = g.getFont()
        color = g.getColor()
        width = @bounds[0]
        height = @bounds[1]
        begin
            g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 22))
            if @counter
                GDSettingsDialog.box(g, ((((x + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((width - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((height - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x162944)
                self.glyph(g, @title, ((((x + 13) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 32)
                GDSettingsDialog.text(g, (@amount).to_s, ((((x + 51) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (height).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
                return
            end
            GDSettingsDialog.box(g, ((((x + 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((width - 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((height - 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x18263a)
            g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 30))
            GDSettingsDialog.text(g, @title, ((((x + @bounds[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 64) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
            g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 22))
            GDSettingsDialog.text(g, "Coins " + (self.money("Coins")).java_text + "     Gems " + (self.money("Gems")).java_text, ((((x + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 64) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xfadb77)
            GDSettingsDialog.box(g, ((((x + @bounds[13]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[14]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @bounds[15], @bounds[16], 0x9b4564)
            GDSettingsDialog.center(g, "X", ((((x + @bounds[13] + (@bounds[15]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[14] + (@bounds[16]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if @groups.size() > 1
                i = 0
                while i < @groups.size()
                    tab = ((((x + @bounds[9] + i * (@bounds[11] + @bounds[4])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    GDSettingsDialog.box(g, tab, ((((y + @bounds[10]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @bounds[11], @bounds[12], (@page == i ? 0x3574aa : 0x324763))
                    GDSettingsDialog.center(g, @groups.get(i), ((((tab + (@bounds[11]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[10] + (@bounds[12]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    i += 1
                end
            end
            available = 0
            (@items).java_for_each do |item|
                if !(self.current(item))
                    next
                end
                index = (((((jp = available; available = ((((available + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp) - @offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if index < 0
                    next
                end
                if index >= self.capacity()
                    break
                end
                self.paintRow(g, item, ((((x + self.left(index)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + self.top(index)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            count = self.visibleCount()
            if count > self.capacity()
                edge = ((((x + width - 61) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(g, edge, ((((y + @bounds[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "^", ((((edge + 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[6] + 25) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.box(g, edge, ((((y + height - 89) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "v", ((((edge + 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + height - 64) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.text(g, ((((((@offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_s + " - " + ([count, ((((@offset + self.capacity()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min).to_s + " / " + (count).to_s, ((((x + @bounds[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 139) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xb5deff)
            end
        ensure
            g.setFont(original)
            g.setColor(color)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDShopDialog.new("", false, false, (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDShopDialog.java_static_fields
            return GDShopDialog.const_get(name, false) if GDShopDialog.const_defined?(name, false)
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
module ::Org; module Allbinary; module Game; module Layer; autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false); end; end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)

begin
    GDShopDialog.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

