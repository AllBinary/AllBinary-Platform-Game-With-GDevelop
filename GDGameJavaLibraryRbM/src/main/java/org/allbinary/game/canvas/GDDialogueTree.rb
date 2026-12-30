# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/lang/JavaString"
# require "java/io/IOException"

module ::Org; module Allbinary; module Game; module Canvas

# Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
class GDDialogueTree
    attr_accessor :branches, :visited, :flags, :lines, :choices, :destinations, :enabled, :offsets, :directives, :commands, :nextDirective, :kind, :line, :command, :parameters, :cursor, :visible, :selected, :changed, :called, :waitUntil

    def jfields_org_allbinary_game_canvas_GDDialogueTree
        @branches = ::Java::Util::HashMap.new()
        @visited = ::Java::Util::HashSet.new()
        @flags = ::Java::Util::HashMap.new()
        @lines = ::Java::Util::ArrayList.new()
        @choices = ::Java::Util::ArrayList.new()
        @destinations = ::Java::Util::ArrayList.new()
        @enabled = ::Java::Util::ArrayList.new()
        @offsets = ::Java::Util::ArrayList.new()
        @directives = ::Java::Util::ArrayList.new()
        @commands = ::Java::Util::HashMap.new()
        @nextDirective = 0 unless instance_variable_defined?(:@nextDirective)
        @kind = ""
        @line = ""
        @command = ""
        @parameters = ""
        @cursor = 0 unless instance_variable_defined?(:@cursor)
        @visible = 0 unless instance_variable_defined?(:@visible)
        @selected = 0 unless instance_variable_defined?(:@selected)
        @changed = -1
        @called = -1
        @waitUntil = 0 unless instance_variable_defined?(:@waitUntil)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDDialogueTree
    end
    

    # throws IOException
    def self.register(name, chunks)
        count = 0
        jfaN65878 = chunks
        jfiN65878 = 0
        while jfiN65878 < jfaN65878.length
            chunk = jfaN65878[jfiN65878]
            jfiN65878 += 1
            if (chunk.length & 1) != 0
                raise IOError.new("Incomplete dialogue data")
            end
            count = ((((count + (chunk.length).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        bytes = (Array.new(count, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
        index = 0
        jfaN66126 = chunks
        jfiN66126 = 0
        while jfiN66126 < jfaN66126.length
            chunk = jfaN66126[jfiN66126]
            jfiN66126 += 1
            i = 0
            while i < chunk.length
                high = HEX.indexOf(chunk[i])
                low = HEX.indexOf(chunk[((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                if high < 0 || low < 0
                    raise IOError.new("Invalid dialogue data")
                end
                (java_aN66399 = bytes; java_iN66399 = (jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN66399[java_iN66399] = (((((((((high) << ((4) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | low)).to_i + 128) % 256 - 128))
                i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        RESOURCES.put(name, (bytes).pack("c*").force_encoding("UTF-8"))
    end
    

    # throws Exception
    def load(file)
        if file.empty? || file.include?("..") || file.include?(":") || file.include?("/") || file.include?("\\")
            raise IOError.new("Expected a local dialogue resource")
        end
        if !(RESOURCES.containsKey(file))
            raise IOError.new("Missing dialogue file " + (file).java_text)
        end
        self.read(RESOURCES.get(file))
    end
    

    # throws Exception
    def read(data)
        tree = ::Org::Json::Me::JSONArray.new(data)
        @branches.clear()
        @kind = ""
        i = 0
        while i < tree.length()
            node = tree.getJSONObject(i)
            @branches.put(node.getString("title").trim(), node.getString("body"))
            i += 1
        end
    end
    

    def condition(text)
        and_ = (text.index(" and ") || -1)
        if and_ >= 0
            return self.condition(text[0...and_]) && self.condition(text[((((and_ + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
        end
        eq = (text.index("==") || -1)
        key = ((eq < 0 ? text : text[0...eq])).replace("$", "").trim()
        expected = eq < 0 || "true".casecmp?(text[((((eq + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].strip)
        return @flags.getOrDefault(key, false) == expected
    end
    

    def active()
        return @enabled.isEmpty() || @enabled.get(((((@enabled.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def start(title, frame)
        @kind = ""
        if !(@branches.containsKey(title))
            return
        end
        @visited.add(title)
        @lines.clear()
        @enabled.clear()
        @choices.clear()
        @destinations.clear()
        @cursor = 0
        @waitUntil = 0
        @line = ""
        @visible = 0
        body = @branches.get(title)
        at = 0
        while at < body.length
            end_ = body.indexOf("\n", at)
            line = body[at...(end_ < 0 ? body.length : end_)].strip
            if !(line.empty?)
                @lines.add(line)
            end
            at = (end_ < 0 ? body.length : ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
        self.next_(frame)
    end
    

    def command_j2(token, frame)
        space = token.indexOf(" ")
        name = (space < 0 ? token : token[0...space])
        arguments = (space < 0 ? "" : token[((((space + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].strip)
        if ("if" == name)
            @enabled.add(self.active() && self.condition(arguments))
        elsif ("else" == name) && !(@enabled.isEmpty())
            prior = @enabled.remove(((((@enabled.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @enabled.add(self.active() && !(prior))
        elsif ("endif" == name) && !(@enabled.isEmpty())
            @enabled.remove(((((@enabled.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        elsif self.active()
            separator = (arguments.index(" to ") || -1)
            if ("set" == name) && separator > 0
                @flags.put(arguments[0...separator].gsub("$", "").trim(), (arguments[((((separator + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].strip).java_text)
            elsif ("wait" == name)
                @waitUntil = (::Time.now.to_f * 1000).to_i + JavaSemanticsText.parse_int(arguments, 10, 32)
            else
                if @called != frame
                    @commands.clear()
                end
                @commands.put(name, arguments)
                @command = name
                @parameters = arguments
                @called = frame
            end
        end
    end

    def command(*java_overload_args)
        return command_j2(*java_overload_args) if java_overload_args.length == 2
        return @command if java_overload_args.empty?
        raise ArgumentError, "No method command takes #{java_overload_args.length} arguments"
    end
    

    def next_(frame)
        @kind = ""
        @choices.clear()
        @destinations.clear()
        while @cursor < @lines.size()
            value = @lines.get((jp = @cursor; @cursor = ((((@cursor + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp))
            while value.start_with?("<<") && value.include?(">>")
                end_ = (value.index(">>") || -1)
                self.command(value[2...end_].strip, frame)
                value = value[((((end_ + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].strip
            end
            if !(self.active()) || value.empty?
                next
            end
            option = (value.index("[[") || -1)
            if option > 0
                @lines.add(@cursor, value[option..])
                value = value[0...option].strip
            end
            if value.start_with?("[[") && value.include?("]]")
                while value.start_with?("[[") && value.include?("]]")
                    close = (value.index("]]") || -1)
                    item = value[2...close].strip
                    bar = item.indexOf("|")
                    @choices.add((bar < 0 ? item : item[0...bar].strip))
                    @destinations.add(item[((((bar + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].strip)
                    value = value[((((close + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].strip
                end
                if @cursor < @lines.size() && @lines.get(@cursor).startsWith("[[")
                    next
                end
                @kind = "options"
                @selected = 0
                @changed = frame
                return
            end
            @kind = "text"
            @offsets.clear()
            @directives.clear()
            @nextDirective = 0
            content = ::Java::Lang::StringBuilder.new()
            start = 0
            while start < value.length
                open = value.indexOf("<<", start)
                close = (open < 0 ? -1 : value.indexOf(">>", ((((open + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if close < 0
                    content.append(value[start..])
                    break
                end
                content.append(value[start...open])
                @offsets.add(content.length())
                @directives.add(value[((((open + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...close].strip)
                start = ((((close + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            @line = content.to_s
            @visible = 0
            return
        end
    end
    

    def optionCount()
        return @choices.size()
    end
    

    def option(index)
        return (index >= 0 && index < @choices.size() ? @choices.get(index) : "")
    end
    

    def expression(function, argument)
        case function
        when "LineText"
                return @line
        when "ClippedLineText"
                return @line[0...@visible]
        when "CommandParameter"
                if ("-1" == argument)
                    return @command
                end
                parts = @parameters.java_split(" ")
                index = JavaSemanticsText.parse_int(argument, 10, 32)
                return (index >= 0 && index < parts.length ? parts[index] : "")
        when "VerticalOptionsList"
                text = ::Java::Lang::StringBuilder.new()
                i = 0
                while i < @choices.size()
                    if i > 0
                        text.append("\n")
                    end
                    text.append((i == @selected ? argument : " ")).append(@choices.get(i))
                    i += 1
                end
                return text
        else
                return ""
        end
    end
    

    def select(index, frame)
        count = @choices.size()
        if count == 0
            return
        end
        next_ = ((((((((index).java_rem(count)) + count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(count)
        if @selected != next_
            @selected = next_
            @changed = frame
        end
    end
    

    def runDirectives(frame)
        while @nextDirective < @offsets.size() && @offsets.get(@nextDirective) <= @visible
            self.command(@directives.get((jp = @nextDirective; @nextDirective = ((((@nextDirective + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)), frame)
        end
    end
    

    # throws Exception
    def saveState()
        data = ::Org::Json::Me::JSONObject.new()
        variables = ::Org::Json::Me::JSONObject.new()
        seen = ::Org::Json::Me::JSONObject.new()
        (@flags.keySet()).java_for_each do |name|
            variables.put(name, @flags.get(name))
        end
        (@visited).java_for_each do |name|
            seen.put(name, true)
        end
        data.put("variables", variables)
        data.put("visited", seen)
        return data
    end
    

    # throws Exception
    def loadState(value)
        if value.empty?
            return
        end
        data = ::Org::Json::Me::JSONObject.new(value)
        variables = data.getJSONObject("variables")
        seen = data.getJSONObject("visited")
        @flags.clear()
        @visited.clear()
        (variables.keysAsArray()).java_for_each do |key|
            @flags.put(key, (variables.get(key).to_s).java_text)
        end
        (seen.keysAsArray()).java_for_each do |key|
            if (seen.get(key).to_s.to_s.downcase == "true")
                @visited.add(key)
            end
        end
    end
    

    # throws Exception
    def execute(instruction, type, frame)
        case type
        when "KeyPressed"
                return instruction.state.held(instruction.p(1))
        when "KeyReleased"
                return instruction.state.justReleased(instruction.p(1))
        when "LoadDialogueFromJsonFile"
                self.load(instruction.p(1))
                
        when "StartDialogueFromBranch"
                self.start(instruction.text(instruction.p(0)), frame)
                
        when "IsDialogueRunning"
                return !(@kind.empty?)
        when "IsDialogueLineType"
                return (@kind == instruction.text(instruction.p(0)))
        when "IsCommandCalled"
                requested = instruction.text(instruction.p(0))
                if @called != frame || !(@commands.containsKey(requested))
                    return false
                end
                @command = requested
                @parameters = @commands.get(requested)
                return true
        when "GoToNextLine"
                self.next_(frame)
                
        when "HasClippedTextScrollingCompleted"
                return @visible >= @line.length
        when "CompleteClippedTextScrolling"
                @visible = @line.length
                self.runDirectives(frame)
                
        when "ScrollClippedText"
                if @visible < @line.length && (::Time.now.to_f * 1000).to_i >= @waitUntil
                    first = @line[(jp = @visible; @visible = ((((@visible + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]
                    if (first).ord >= 0xd800 && (first).ord <= 0xdbff && @visible < @line.length
                        @visible = ((((@visible + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    self.runDirectives(frame)
                end
                
        when "SelectPreviousOption"
                self.select(((((@selected - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
                
        when "SelectNextOption"
                self.select(((((@selected + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
                
        when "SelectOption"
                self.select(((instruction.n(0)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), frame)
                
        when "ConfirmSelectOption"
                if !(@destinations.isEmpty())
                    self.start(@destinations.get(@selected), frame)
                end
                
        when "HasSelectedOptionChanged"
                return frame == @changed
        when "WasBranchVisited"
                return @visited.contains(instruction.text(instruction.p(0)))
        when "SetBooleanVariable"
                @flags.put(instruction.text(instruction.p(0)), (instruction.p(1)).java_text)
                
        when "CompareDialogueStateBooleanVariable"
                return @flags.getOrDefault(instruction.text(instruction.p(0)), false) == (instruction.p(1).to_s.downcase == "true")
        when "SaveState"
                instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), self.saveState())
                
        when "LoadState"
                path = instruction.p(0)
                owner = instruction.owner(path)
                if instruction.variables.has(owner, path)
                    self.loadState(instruction.variables.get(owner, path).to_s)
                end
                
        when "ClearState"
                @flags.clear()
                @visited.clear()
                
        else
                return false
        end
        return true
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:HEX, "0123456789abcdef")
        begin
            const_set(:RESOURCES, ::Java::Util::HashMap.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:RESOURCES, :HEX].include?(name)
            GDDialogueTree.java_static_fields
            return GDDialogueTree.const_get(name, false) if GDDialogueTree.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :HashSet, "java/util/HashSet" unless const_defined?(:HashSet, false); end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
require "java/lang/System"

begin
    GDDialogueTree.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

