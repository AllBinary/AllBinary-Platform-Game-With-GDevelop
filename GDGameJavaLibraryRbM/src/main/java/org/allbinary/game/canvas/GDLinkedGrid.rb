# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# LinkTools searches expand from the targets through the caller's eligible objects. 
class GDLinkedGrid
    class Node
        attr_accessor :layer, :cost, :depth

        def jfields_org_allbinary_game_canvas_GDLinkedGrid_Node
            @layer = nil unless instance_variable_defined?(:@layer)
            @cost = 0.0 unless instance_variable_defined?(:@cost)
            @depth = 0 unless instance_variable_defined?(:@depth)
        end
        

        def initialize(layer, cost, depth)
            cost = cost.to_f
            jfields_org_allbinary_game_canvas_GDLinkedGrid_Node
            @layer = layer
            @cost = cost
            @depth = depth
        end
    end
    class Motion
        attr_accessor :path, :next, :x, :y, :speed, :atNode
        alias_method :next_, :next
        alias_method :next_=, :next=

        def jfields_org_allbinary_game_canvas_GDLinkedGrid_Motion
            @path = ::Java::Util::ArrayList.new()
            @next = 0 unless instance_variable_defined?(:@next)
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @speed = 0.0 unless instance_variable_defined?(:@speed)
            @atNode = false unless instance_variable_defined?(:@atNode)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDLinkedGrid_Motion
        end
        

        def moving()
            return @next < @path.size()
        end
        

        def arrived()
            return @atNode && !(self.moving())
        end
        

        # throws Exception
        def route(data, actor, terrain, destinations, costClass)
            @path.clear()
            @next = 0
            @atNode = false
            @speed = 0.0
            @x = actor.gdObject.X()
            @y = actor.gdObject.Y()
            toward = ::Java::Util::IdentityHashMap.new()
            available = ::Java::Util::IdentityHashMap.new()
            (terrain).java_for_each do |cell|
                if !(cell.isDestroyed())
                    available.put(cell, true)
                end
            end
            open = ::Java::Util::ArrayList.new()
            (destinations).java_for_each do |destination|
                if !(destination.isDestroyed())
                    open.add(Node.new(destination, 0, 0))
                    available.remove(destination)
                end
            end
            field = "linktools_Cost." + (costClass).java_text
            while !(open.isEmpty()) && !(toward.containsKey(actor))
                current = open.remove(((((open.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                linked = current.layer.linkedGDGameLayerList
                i = 0
                while i < linked.size()
                    adjacent = linked.get(i)
                    if adjacent == actor
                        toward.put(actor, current.layer)
                        break
                    end
                    if available.remove(adjacent) == nil
                        i += 1; next
                    end
                    if !(costClass.empty?) && !(data.variables.has(adjacent.gdObject, field))
                        i += 1; next
                    end
                    weight = (costClass.empty? ? 1 : data.numericVariable(adjacent.gdObject, field))
                    toward.put(adjacent, current.layer)
                    GDLinkedGrid.enqueue(open, Node.new(adjacent, current.cost + weight, ((((current.depth + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    i += 1
                end
            end
            step = actor
            while toward.containsKey(step)
                destination = toward.get(step)
                if destination.gdObject.X() != step.gdObject.X() || destination.gdObject.Y() != step.gdObject.Y()
                    @path.add([destination.gdObject.X(), destination.gdObject.Y()])
                end
                step = destination
            end
            return self.moving()
        end
        

        # throws Exception
        def step(actor, millis, acceleration, maximum, rotate, rotationSpeed, offset)
            acceleration = acceleration.to_f
            maximum = maximum.to_f
            rotationSpeed = rotationSpeed.to_f
            offset = offset.to_f
            if !(self.moving())
                return
            end
            dt = (millis).to_f / 1000.0
            @speed = (maximum).java_min(@speed + acceleration * dt)
            target = @path.get(@next)
            dx = (target[0]).to_f - @x
            dy = (target[1]).to_f - @y
            remaining = Math.hypot(dx, dy)
            travel = @speed * dt
            @atNode = remaining <= travel
            if @atNode
                @x = (target[0]).to_f
                @y = (target[1]).to_f
                @next = ((((@next + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if !(self.moving())
                    @speed = 0.0
                end
            else
                @x += dx * travel / remaining
                @y += dy * travel / remaining
            end
            if rotate
                heading = ((Math.atan2(dy, dx)) * 180 / Math::PI) + offset
                angle = actor.gdObject.Angle()
                turn = Math.IEEEremainder(heading - angle, 360)
                maxTurn = rotationSpeed * dt
                actor.gdObject.setAngle(((((angle + (-maxTurn).java_max((maxTurn).java_min(turn))).java_round).to_i + 32768) % 65536 - 32768), actor)
            end
            actor.setPosition((((((@x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((@y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), actor.getZP())
            actor.updateGDObject(0)
        end
    end
    

    def initialize()
    end
    

    def self.enqueue(open, node)
        left = 0
        right = open.size()
        while left < right
            middle = ((((((left + right) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)
            current = open.get(middle)
            if current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)
                right = middle
            else
                left = ((((middle + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        open.add(left, node)
    end
    

    # throws Exception
    def self.pathAction(data, operation)
        data.collect(data.p(0), data.selection)
        terrain = ::Java::Util::ArrayList.new()
        destinations = ::Java::Util::ArrayList.new()
        if (operation == "MoveTo")
            data.collect(data.p(2), terrain)
            data.collect(data.p(3), destinations)
        end
        result = false
        data.selected = 0
        while data.selected < data.selection.size()
            actor = data.selection.get(data.selected)
            if actor.isDestroyed()
                data.selected += 1; next
            end
            if (operation == "MoveTo")
                motion = Motion.new()
                if motion.route(data, actor, terrain, destinations, data.text(data.p(4)))
                    data.state.linkMotion.put(actor, motion)
                    result = true
                else
                    data.state.linkMotion.remove(actor)
                end
                data.selected += 1; next
            end
            motion = data.state.linkMotion.get(actor)
            if motion == nil
                data.selected += 1; next
            end
            if (operation == "ForgetPath")
                data.state.linkMotion.remove(actor)
                result = true
            elsif (operation == "HasReachedNode") && motion.atNode || (operation == "HasReachedDestination") && motion.arrived() || (operation == "IsMoving") && motion.moving()
                result = true
            end
            data.selected += 1
        end
        return result
    end
    

    # throws Exception
    def self.reach(data, node, weighted)
        matches = data.state.picks(node)
        matches.reset()
        candidates = ::Java::Util::ArrayList.new()
        data.collectScene(data.p(1), candidates)
        (candidates).java_for_each do |layer|
            matches.consider(layer)
        end
        data.collect(data.p(1), candidates)
        available = ::Java::Util::IdentityHashMap.new()
        (candidates).java_for_each do |layer|
            if !(layer.isDestroyed())
                available.put(layer, true)
            end
        end
        targets = ::Java::Util::ArrayList.new()
        data.collect(data.p(2), targets)
        if targets.isEmpty() || available.isEmpty()
            return false
        end
        initial = (weighted ? data.text(data.p(3)) : "")
        limit = data.n((weighted ? 4 : 3))
        costClass = data.text(data.p((weighted ? 5 : 4)))
        maxDepth = (weighted ? data.n(6) : 2147483647)
        skipFirst = weighted && ("yes".casecmp?(data.p(7)) || "true".casecmp?(data.p(7)))
        path = "linktools_Cost." + (costClass).java_text
        open = ::Java::Util::ArrayList.new()
        (targets).java_for_each do |target|
            if target.isDestroyed()
                next
            end
            start = (initial.empty? ? 0 : data.numericVariable(target.gdObject, initial))
            data.variables.set(target.gdObject, GDLinkedGrid::DISTANCE, start)
            GDLinkedGrid.enqueue(open, Node.new(target, start, 0))
        end
        found = false
        while !(open.isEmpty())
            current = open.remove(((((open.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if (current.depth).to_f >= maxDepth
                next
            end
            links = current.layer.linkedGDGameLayerList
            i = 0
            while i < links.size()
                next_ = links.get(i)
                if !(available.containsKey(next_))
                    i += 1; next
                end
                if !(costClass.empty?) && !(data.variables.has(next_.gdObject, path))
                    i += 1; next
                end
                terrain = (costClass.empty? ? 1 : data.numericVariable(next_.gdObject, path))
                cost = (terrain == 0.0 || weighted ? terrain : 1)
                if current.cost + cost > limit
                    i += 1; next
                end
                sum = (skipFirst && current.depth == 0 ? current.cost : current.cost + cost)
                available.remove(next_)
                matches.include(next_)
                found = true
                data.variables.set(next_.gdObject, GDLinkedGrid::DISTANCE, sum)
                GDLinkedGrid.enqueue(open, Node.new(next_, sum, ((((current.depth + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                i += 1
            end
        end
        return found
    end
    

    # throws Exception
    def self.snap(data)
        width = data.n(2)
        height = data.n(3)
        if !(width > 0.0 && height > 0.0)
            return false
        end
        offsetX = data.n(4)
        offsetY = data.n(5)
        data.collect(data.p(1), data.selection)
        (data.selection).java_for_each do |layer|
            if layer.isDestroyed()
                next
            end
            x = (layer.gdObject.X() - offsetX) / width
            y = (layer.gdObject.Y() - offsetY) / height
            col = (2.0 * x).java_round
            row = (2.0 * y).java_round
            if ((((jw = (col + row)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).remainder(2) != 0
                dx = x - (col).to_f * 0.5
                dy = y - (row).to_f * 0.5
                if (dx).abs > (dy).abs
                    col = ((jw = (col + (dx > 0.0 ? 1 : -1))) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
                else
                    row = ((jw = (row + (dy > 0.0 ? 1 : -1))) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
                end
            end
            layer.setPosition((((((offsetX + (col).to_f * 0.5 * width).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((offsetY + (row).to_f * 0.5 * height).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
            layer.updateGDObject(0)
        end
        return true
    end
    

    # throws Exception
    def self.linkIsometric(data)
        width = data.n(3)
        height = data.n(4)
        if !(width > 0.0 && height > 0.0)
            return false
        end
        diagonal = "yes".casecmp?(data.p(5)) || "true".casecmp?(data.p(5))
        neighbors = ::Java::Util::ArrayList.new()
        data.collect(data.p(1), data.selection)
        data.collect(data.p(2), neighbors)
        (data.selection).java_for_each do |source|
            if source.isDestroyed()
                next
            end
            (neighbors).java_for_each do |neighbor|
                if source == neighbor || neighbor.isDestroyed()
                    next
                end
                x = (source.gdObject.X() - neighbor.gdObject.X()).abs
                y = (source.gdObject.Y() - neighbor.gdObject.Y()).abs
                if GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))
                    GDInstruction.link(source, neighbor)
                end
            end
        end
        return true
    end
    

    def self.inCell(x, y, width, height)
        x = x.to_f
        y = y.to_f
        width = width.to_f
        height = height.to_f
        return (x).abs / width + (y).abs / height < 0.5
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:DISTANCE, "__linkTools.weightSum")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:DISTANCE].include?(name)
            GDLinkedGrid.java_static_fields
            return GDLinkedGrid.const_get(name, false) if GDLinkedGrid.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDInstanceSelection, "org/allbinary/game/canvas/GDInstanceSelection" unless const_defined?(:GDInstanceSelection, false)
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)

begin
    GDLinkedGrid.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

