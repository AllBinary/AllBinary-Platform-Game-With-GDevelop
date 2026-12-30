# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Shared state of the objective, inventory and pause panels in a scene. 
class GDQuestUI
    attr_accessor :items, :enabled
    class Task
        attr_accessor :title, :target, :reward, :progress, :claimed

        def jfields_org_allbinary_game_canvas_GDQuestUI_Task
            @title = nil unless instance_variable_defined?(:@title)
            @target = 0 unless instance_variable_defined?(:@target)
            @reward = 0 unless instance_variable_defined?(:@reward)
            @progress = 0 unless instance_variable_defined?(:@progress)
            @claimed = false unless instance_variable_defined?(:@claimed)
        end
        

        def initialize(title, target, reward)
            jfields_org_allbinary_game_canvas_GDQuestUI_Task
            @title = title
            @target = [1, target].max
            @reward = reward
        end
    end
    class Item
        attr_accessor :name, :consumable, :count, :equipped

        def jfields_org_allbinary_game_canvas_GDQuestUI_Item
            @name = nil unless instance_variable_defined?(:@name)
            @consumable = false unless instance_variable_defined?(:@consumable)
            @count = 0 unless instance_variable_defined?(:@count)
            @equipped = false unless instance_variable_defined?(:@equipped)
        end
        

        def initialize(name, consumable)
            jfields_org_allbinary_game_canvas_GDQuestUI_Item
            @name = name
            @consumable = consumable
        end
    end
    class Panel
        attr_accessor :ui, :type, :title, :inventory, :width, :height, :tasks, :opened, :interactive, :closed, :used, :claimed, :sampled, :banner, :until, :previousScale, :markerX, :markerY, :pointing
        alias_method :until_, :until
        alias_method :until_=, :until=

        def jfields_org_allbinary_game_canvas_GDQuestUI_Panel
            @ui = nil unless instance_variable_defined?(:@ui)
            @type = nil unless instance_variable_defined?(:@type)
            @title = nil unless instance_variable_defined?(:@title)
            @inventory = nil unless instance_variable_defined?(:@inventory)
            @width = 0 unless instance_variable_defined?(:@width)
            @height = 0 unless instance_variable_defined?(:@height)
            @tasks = ::Java::Util::LinkedHashMap.new()
            @opened = false unless instance_variable_defined?(:@opened)
            @interactive = true
            @closed = -1
            @used = -1
            @claimed = -1
            @sampled = -1
            @banner = ""
            @until = 0 unless instance_variable_defined?(:@until)
            @previousScale = 1.0
            @markerX = 0 unless instance_variable_defined?(:@markerX)
            @markerY = 0 unless instance_variable_defined?(:@markerY)
            @pointing = false unless instance_variable_defined?(:@pointing)
        end
        

        def initialize(ui, type, title, inventory, width, height)
            jfields_org_allbinary_game_canvas_GDQuestUI_Panel
            @ui = ui
            @type = type
            @title = title
            @inventory = inventory
            @width = width
            @height = height
        end
        

        def show(state, open)
            if @opened == open
                return
            end
            if ("PauseDialog" == @type)
                if open
                    @previousScale = state.timeScale
                end
                state.timeScale = (open ? 0 : @previousScale)
            end
            @opened = open
            if !(open)
                @closed = state.frameIndex()
            end
        end
        

        # throws Exception
        def input(data, layer)
            state = data.state
            frame = state.frameIndex()
            if frame == @sampled
                return
            end
            @sampled = frame
            if @opened && state.justPressed("Escape") && !(("PauseDialog" == @type))
                self.show(state, false)
            end
            if !(@opened) && !(("InventoryBar" == @type))
                return
            end
            if ("MissionsDialog" == @type)
                row = 0
                (@tasks.values()).java_for_each do |task|
                    if !(task.claimed) && task.progress >= task.target && state.titleHit(layer, [@width, @height, 12, ((((54 + row * 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((@width - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 40]) == 0
                        @claimed = frame
                        task.claimed = true
                        data.variables.set(layer.gdObject, "ClaimedAmount", task.reward)
                    end
                    row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            elsif ("PauseDialog" == @type)
                if state.titleHit(layer, [@width, @height, 0, 50, @width, ((((@height - 50) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) == 0
                    self.show(state, false)
                end
            elsif @interactive
                slot = 0
                (@ui.items.keySet()).java_for_each do |key|
                    item = @ui.items.get(key)
                    if item.count < 1
                        next
                    end
                    bar = ("InventoryBar" == @type)
                    x = (bar ? ((((slot * 84) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 12)
                    y = (bar ? 8 : ((((54 + slot * 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    w = (bar ? 80 : ((((@width - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if item.consumable && (state.justPressed("Num" + ((((((slot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_s) || state.titleHit(layer, [@width, @height, x, y, w, (bar ? 88 : 40)]) == 0)
                        @ui.quantity(data, @inventory, key, ((((item.count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        @used = frame
                        break
                    end
                    slot = ((((slot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        

        # throws Exception
        def process(data, layer, op)
            state = data.state
            self.input(data, layer)
            case op
            when "IsOpen"
                    return @opened
            when "WasClosed"
                    return @closed == state.frameIndex()
            when "WasItemUsed"
                    return @used == state.frameIndex()
            when "WasRewardClaimed"
                    return @claimed == state.frameIndex()
            when "Toggle"
                    self.show(state, !(@opened))
                    
            when "Open"
                    self.show(state, true)
                    
            when "Close"
                    self.show(state, false)
                    
            when "SetInteractive"
                    @interactive = "yes".casecmp?(data.p(1))
                    
            when "StartMission"
                    @banner = (data.text(data.p(1))).java_text + "  -  " + (data.text(data.p(2))).java_text
                    @until = (::Time.now.to_f * 1000).to_i + 4000
                    
            when "CompleteMission"
                    @banner = "Mission complete!"
                    @until = (::Time.now.to_f * 1000).to_i + 4000
                    
            when "AddMission", "AddObjective"
                    mission = (op == "AddMission")
                    @tasks.put(data.text(data.p(1)), Task.new(data.text(data.p(2)), ((data.n((mission ? 4 : 3))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (mission ? ((data.n(5)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) : 0)))
                    
            when "AddObjectiveProgress", "CompleteObjective", "SetMissionProgress", "AddMissionProgress"
                    task = @tasks.get(data.text(data.p(1)))
                    if task == nil
                        return false
                    end
                    if (op == "CompleteObjective")
                        task.progress = task.target
                    elsif (op == "SetMissionProgress")
                        task.progress = ((data.n(2)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                    else
                        task.progress = ((((task.progress + ((data.n(2)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    
            when "PointToObject"
                    targets = ::Java::Util::ArrayList.new()
                    data.collect(data.p(2), targets)
                    @pointing = !(targets.isEmpty())
                    if @pointing
                        @markerX = targets.get(0).gdObject.CenterX()
                        @markerY = targets.get(0).gdObject.Y() - 16
                    end
                    
            when "ClearTarget"
                    @pointing = false
                    
            else
                    return false
            end
            return true
        end
        

        def paint(graphics, x, y)
            if @type.end_with?("Dialog") && !(@opened)
                return
            end
            oldFont = graphics.getFont()
            oldColor = graphics.getColor()
            begin
                graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 16))
                if (@type == "ObjectiveMarker")
                    if @pointing
                        GDSettingsDialog.center(graphics, "V", @markerX, @markerY)
                    end
                    return
                end
                if (@type == "MissionBanner")
                    if (::Time.now.to_f * 1000).to_i < @until
                        GDSettingsDialog.box(graphics, x, y, @width, 46, 0x263e5b)
                        GDSettingsDialog.center(graphics, @banner, ((((x + (@width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 23) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    end
                    return
                end
                GDSettingsDialog.box(graphics, x, y, @width, @height, 0x162840)
                GDSettingsDialog.center(graphics, @title, ((((x + (@width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + 18) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if (@type == "PauseDialog")
                    GDSettingsDialog.center(graphics, "Resume", ((((x + (@width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (@height).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                elsif @type.start_with?("Inventory")
                    slot = 0
                    (@ui.items.values()).java_for_each do |item|
                        if item.count < 1
                            next
                        end
                        bar = (@type == "InventoryBar")
                        left = (bar ? ((((x + slot * 84 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : ((((x + 12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        top = (bar ? ((((y + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : ((((y + 54 + slot * 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        w = (bar ? 80 : ((((@width - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? 0x236e72 : 0x34516c))
                        GDSettingsDialog.center(graphics, item.name, ((((left + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + ((bar ? 26 : 20))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if bar
                            GDSettingsDialog.center(graphics, "x" + (item.count).to_s, ((((left + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 60) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        end
                        slot = ((((slot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                else
                    row = 0
                    (@tasks.values()).java_for_each do |task|
                        progress = ([task.progress, task.target].min).to_s + " / " + (task.target).to_s
                        done = task.progress >= task.target
                        claim = !(task.claimed) && done && task.reward > 0
                        GDSettingsDialog.text(graphics, (task.title).java_text + "   " + (((claim ? "Claim " + (task.reward).to_s : progress))).java_text, ((((x + 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + ((@opened ? ((((74 + 44 * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : ((((45 + 25 * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (done ? 0x8ce6aa : 0xe4edf4))
                        row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                end
            ensure
                graphics.setFont(oldFont)
                graphics.setColor(oldColor)
            end
        end

        def self.java_static_fields
            return if @java_static_fields_started
            @java_static_fields_started = true
            begin
                const_set(:EMPTY, Panel.new(GDQuestUI.new(), "", "", "", 0, 0))
            rescue StandardError
                @java_static_fields_started = false
                raise
            end
        end

        def self.const_missing(name)
            if [:EMPTY].include?(name)
                Panel.java_static_fields
                return Panel.const_get(name, false) if Panel.const_defined?(name, false)
                return nil
            end
            super
        end
    end

    def jfields_org_allbinary_game_canvas_GDQuestUI
        @items = ::Java::Util::LinkedHashMap.new()
        @enabled = false unless instance_variable_defined?(:@enabled)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDQuestUI
    end
    

    def panel(type, title, inventory, w, h)
        @enabled = true
        return Panel.new(self, type, title, inventory, w, h)
    end
    

    def reset()
        @items.clear()
        @enabled = false
    end
    

    # throws Exception
    def quantity(data, inventory, id, count)
        if !(@items.containsKey(id))
            @items.put(id, Item.new(id, false))
        end
        total = [0, count].max
        @items.get(id).count = total
        data.variables.set(data.scene, "Inventories." + (inventory).java_text + "." + (id).java_text + ".Count", total)
    end
    

    # throws Exception
    def process(data, instruction)
        if ("InventoryUI::DefineItem" == instruction)
            @items.put(data.text(data.p(1)), Item.new(data.text(data.p(2)), ("Consumable" == data.text(data.p(5)))))
            return true
        end
        if ("Inventories::SetItemCount" == instruction)
            self.quantity(data, data.text(data.p(3)), data.text(data.p(4)), ((data.n(2)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
            return true
        end
        if ("InventoryUI::AddItems" == instruction) || ("Inventories::RemoveItem" == instruction)
            id = data.text(data.p(2))
            current = (@items.containsKey(id) ? @items.get(id).count : 0)
            self.quantity(data, data.text(data.p(1)), id, ((((current + ((instruction.end_with?("RemoveItem") ? -1 : ((data.n(3)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            return true
        end
        if ("Inventories::SetIsItemEquipped" == instruction)
            item = @items.get(data.text(data.p(2)))
            if item == nil
                return false
            end
            item.equipped = "yes".casecmp?(data.p(3))
            return true
        end
        data.collect(data.p(0), data.selection)
        accepted = false
        operation = instruction[instruction.lastIndexOf("::") + 2..]
        (data.selection).java_for_each do |layer|
            if layer.questPanel != Panel::EMPTY
                accepted |= layer.questPanel.process(data, layer, operation)
            end
        end
        return accepted
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :LinkedHashMap, "java/util/LinkedHashMap" unless const_defined?(:LinkedHashMap, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)
require "java/lang/System"

begin
    GDQuestUI::Panel.java_static_fields
rescue StandardError
end

end; end; end; end

