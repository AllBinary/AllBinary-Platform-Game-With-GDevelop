# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaLambda"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Cell paths with rectangular obstacle costs, in layer coordinates. 
class GDPathMotion
    attr_accessor :provider, :obstacles, :speedLimits, :grids, :routes, :navigationCells, :originX, :originY, :columns, :rows, :cellWidth, :cellHeight, :navigationObstacles
    # Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
    module Navigation
        

        def findPath(startX, startY, endX, endY)
            return super if defined?(super)
            raise NotImplementedError
        end
    end
    module NavigationFactory
        

        def bake(cells, columns, rows)
            return super if defined?(super)
            raise NotImplementedError
        end
    end
    class Obstacle
        attr_accessor :objects, :cost

        def jfields_org_allbinary_game_canvas_GDPathMotion_Obstacle
            @objects = nil unless instance_variable_defined?(:@objects)
            @cost = 0.0 unless instance_variable_defined?(:@cost)
        end
        

        def initialize(objects, cost)
            cost = cost.to_f
            jfields_org_allbinary_game_canvas_GDPathMotion_Obstacle
            @objects = objects
            @cost = cost
        end
    end
    class Node
        include Comparable
        attr_accessor :id, :score

        def jfields_org_allbinary_game_canvas_GDPathMotion_Node
            @id = 0 unless instance_variable_defined?(:@id)
            @score = 0.0 unless instance_variable_defined?(:@score)
        end
        

        def initialize(id, score)
            score = score.to_f
            jfields_org_allbinary_game_canvas_GDPathMotion_Node
            @id = id
            @score = score
        end
        

        def compareTo(other)
            return Double.compare(@score, other.score)
        end
        java_overload :compareTo, 1
    end
    class Route
        attr_accessor :points, :x, :y, :speed, :angle, :heading, :targetX, :targetY, :next, :pending, :failedRefresh
        alias_method :next_, :next
        alias_method :next_=, :next=

        def jfields_org_allbinary_game_canvas_GDPathMotion_Route
            @points = ::Java::Util::ArrayList.new()
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @speed = 0.0 unless instance_variable_defined?(:@speed)
            @angle = 0.0 unless instance_variable_defined?(:@angle)
            @heading = 0.0 unless instance_variable_defined?(:@heading)
            @targetX = 0 unless instance_variable_defined?(:@targetX)
            @targetY = 0 unless instance_variable_defined?(:@targetY)
            @next = 0 unless instance_variable_defined?(:@next)
            @pending = true
            @failedRefresh = false unless instance_variable_defined?(:@failedRefresh)
        end
        

        def initialize(anyType, x, y)
            jfields_org_allbinary_game_canvas_GDPathMotion_Route
            @x = anyType.X()
            @y = anyType.Y()
            @angle = anyType.Angle()
            @targetX = x
            @targetY = y
        end
    end

    def jfields_org_allbinary_game_canvas_GDPathMotion
        @provider = GRID
        @obstacles = ::Java::Util::ArrayList.new()
        @speedLimits = ::Java::Util::WeakHashMap.new()
        @grids = ::Java::Util::WeakHashMap.new()
        @routes = ::Java::Util::WeakHashMap.new()
        @navigationCells = ""
        @originX = 0 unless instance_variable_defined?(:@originX)
        @originY = 0 unless instance_variable_defined?(:@originY)
        @columns = 0 unless instance_variable_defined?(:@columns)
        @rows = 0 unless instance_variable_defined?(:@rows)
        @cellWidth = 0 unless instance_variable_defined?(:@cellWidth)
        @cellHeight = 0 unless instance_variable_defined?(:@cellHeight)
        @navigationObstacles = ""
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDPathMotion
    end
    

    def self.registerNavigation(factory)
        @@factory = factory
    end
    

    def movingAround(layer, angle, tolerance)
        angle = angle.to_f
        tolerance = tolerance.to_f
        route = @routes.get(layer)
        return route != nil && route.speed > 0.0 && (Math.IEEEremainder(route.heading - angle, 360)).abs <= tolerance
    end
    

    def speed(layer)
        route = @routes.get(layer)
        return (route == nil ? 0.0 : route.speed)
    end
    

    def found(layer)
        route = @routes.get(layer)
        return route != nil && !(route.pending) && !(route.failedRefresh) && !(route.points.isEmpty())
    end
    

    def paint(layer, graphics, x, y)
        route = @routes.get(layer)
        if route == nil || route.pending
            return
        end
        previous = graphics.getColor()
        graphics.setColor(0x4a4a4a)
        startX = x + (layer.gdObject.width).java_div(2)
        startY = y + (layer.gdObject.height).java_div(2)
        index = route.next_
        while index < route.points.size()
            node = route.points.get(index)
            nextX = ((((x + node[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.gdObject.X() + (layer.gdObject.width).java_div(2)
            nextY = ((((y + node[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.gdObject.Y() + (layer.gdObject.height).java_div(2)
            graphics.drawLine(startX, startY, nextX, nextY)
            graphics.drawLine(startX, ((((startY + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nextX, ((((nextY + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            startX = nextX
            startY = nextY
            index += 1
        end
        graphics.setColor(previous)
    end
    

    def limit(layer)
        return @speedLimits.getOrDefault(layer, 0.0)
    end
    

    def setSpeedLimit(layer, limit)
        limit = limit.to_f
        @speedLimits.put(layer, (0).java_max(limit))
    end
    

    def containsObstacle(obstacle)
        return !(@navigationCells.empty?) && @navigationObstacles.include?("|" + (obstacle.gdObject.name).java_text + "|")
    end
    

    # throws Exception
    def traversable(x, y)
        return self.cost(x, y, 0, 0) > 0.0
    end
    

    def setNavigation(cells, x, y, width, height, cellWidth, cellHeight, obstacles)
        if @columns == width && @rows == height && @originX == x && @originY == y && @cellWidth == cellWidth && @cellHeight == cellHeight && (@navigationCells == cells) && (@navigationObstacles == obstacles)
            return
        end
        if cells.length != ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || cellWidth < 1 || cellHeight < 1
            raise ::Java::Lang::IllegalArgumentException.new("Invalid scene navigation dimensions")
        end
        @provider = @@factory.bake(cells, width, height)
        @navigationCells = cells
        @navigationObstacles = obstacles
        @originX = x
        @originY = y
        @columns = width
        @rows = height
        @cellWidth = cellWidth
        @cellHeight = cellHeight
    end
    

    def distanceSquared(layer)
        route = @routes.get(layer)
        if route == nil
            return 0
        end
        dx = layer.gdObject.X() - route.targetX
        dy = layer.gdObject.Y() - route.targetY
        return ((dx * dx + dy * dy)).java_d2i
    end
    

    def moving(layer)
        return self.found(layer) && self.speed(layer) > 0.0
    end
    

    def reached(layer)
        return !(@routes.containsKey(layer))
    end
    

    # throws Exception
    def stepNavigation(layer, state, behavior, elapsed, speed, acceleration, rotate, rotation, offset, prefix, directions, directionOffset)
        speed = speed.to_f
        acceleration = acceleration.to_f
        rotation = rotation.to_f
        offset = offset.to_f
        directionOffset = directionOffset.to_f
        if !(state.enabled(layer, behavior))
            @routes.remove(layer)
            return
        end
        width = [1, @cellWidth].max
        height = [1, @cellHeight].max
        self.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, @originX, @originY)
        if !(self.moving(layer)) || directions <= 0 || prefix.empty?
            return
        end
        route = @routes.get(layer)
        angle = route.heading - directionOffset
        direction = Math.floorMod((((((angle * (directions).to_f / 360.0).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), directions)
        animation = layer.gdObject.getAnimation((prefix).java_text + (direction).to_s)
        if layer.gdObject.setAnimation(animation)
            layer.resetAnimation()
        end
    end
    

    def clear()
        @provider = GRID
        @navigationCells = ""
        @obstacles.clear()
        @speedLimits.clear()
        @grids.clear()
        @routes.clear()
    end
    

    def beginFrame()
        @obstacles.clear()
    end
    

    def obstacles_j3(objects, blocked, cost)
        cost = cost.to_f
        @obstacles.add(Obstacle.new(objects, (blocked ? -1 : (1).java_max(cost))))
    end
    java_overload_classes(:obstacles_j3) { [::Org::Allbinary::Util::BasicArrayList, nil, nil] }

    def obstacles(*java_overload_args)
        return obstacles_j3(*java_overload_args) if java_overload_args.length == 3
        return @obstacles if java_overload_args.empty?
        raise ArgumentError, "No method obstacles takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def destination(layer, x, y)
        previous = @routes.get(layer)
        if previous != nil && previous.targetX == x && previous.targetY == y
            previous.failedRefresh = false
            return
        end
        route = Route.new(layer.gdObject, x, y)
        if previous != nil && (previous.x).java_round == layer.gdObject.X() && (previous.y).java_round == layer.gdObject.Y()
            route.x = previous.x
            route.y = previous.y
            route.speed = previous.speed
            route.angle = previous.angle
            route.heading = previous.heading
        end
        @routes.put(layer, route)
        grid = @grids.get(layer)
        if !(grid).equal?(nil)
            self.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5])
            if route.points.isEmpty() && previous != nil && previous.next_ < previous.points.size() && (previous.x).java_round == layer.gdObject.X() && (previous.y).java_round == layer.gdObject.Y()
                previous.failedRefresh = true
                @routes.put(layer, previous)
            end
        end
    end
    

    # throws Exception
    def cellCost(costs, index, x, y, borderX, borderY)
        if costs[index] == 0.0
            costs[index] = self.cost(x, y, borderX, borderY)
        end
        return costs[index]
    end
    

    # throws Exception
    def cost(x, y, borderX, borderY)
        if !(@navigationCells.empty?)
            col = Math.floorDiv(((((x - @originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @cellWidth)
            row = Math.floorDiv(((((y - @originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @cellHeight)
            if col < 0 || row < 0 || col >= @columns || row >= @rows
                return (-1).to_f
            end
            return ((@navigationCells[((((row * @columns + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] == "1" ? -1 : 1)).to_f
        end
        rate = 1.0
        (@obstacles).java_for_each do |set|
            i = 0
            while i < set.objects.size()
                obstacle = set.objects.get(i)
                if obstacle.isDestroyed()
                    i += 1; next
                end
                obj = obstacle.gdObject
                if x >= obj.X() - borderX && x < obj.X() + obj.width + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.height + borderY
                    if set.cost < 0.0
                        return (-1).to_f
                    end
                    rate = (rate).java_max(set.cost)
                end
                i += 1
            end
        end
        return rate
    end
    

    # throws Exception
    def plan(route, layer, width, height, diagonal, border, offsetX, offsetY)
        route.pending = false
        obj = layer.gdObject
        if @provider != GRID
            self.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points)
            return
        end
        halfWidth = (layer.hasPathOrigin() || !(@navigationCells.empty?) ? 0 : (obj.width).java_div(2))
        halfHeight = (layer.hasPathOrigin() || !(@navigationCells.empty?) ? 0 : (obj.height).java_div(2))
        borderX = ((((halfWidth + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        borderY = ((((halfHeight + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        sx = Math.floorDiv(obj.X() + halfWidth - offsetX, width)
        sy = Math.floorDiv(obj.Y() + halfHeight - offsetY, height)
        tx = Math.floorDiv(((((route.targetX + halfWidth - offsetX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width)
        ty = Math.floorDiv(((((route.targetY + halfHeight - offsetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), height)
        if (sx != tx || sy != ty) && self.cost(((((offsetX + tx * width + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((offsetY + ty * height + (height).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0
            return
        end
        left = (((([sx, tx].min - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top = (((([sy, ty].min - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        cols = (((((((((tx - sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs + 65) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        rows = (((((((((ty - sy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs + 65) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if cols < 1 || rows < 1 || ((jw = (cols * rows)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) > 1000000
            return
        end
        size = ((((cols * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        start = (((((sy - top) * cols + sx - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end_ = (((((ty - top) * cols + tx - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        distances = (Array.new(size, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
        costs = (Array.new(size, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
        parent = (Array.new(size, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        visited = (Array.new(size, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        queue = ::Java::Util::PriorityQueue.new()
        queue.add(Node.new(start, 0))
        while !(queue.isEmpty())
            id = queue.remove().id
            if visited[id]
                next
            end
            visited[id] = true
            if id == end_
                break
            end
            x = (id).java_rem(cols)
            y = (id).java_idiv(cols)
            dy = -1
            while dy <= 1
                dx = -1
                while dx <= 1
                    if (!(diagonal) && ((((dx * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != 0) || ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 || ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= cols || ((((y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 || ((((y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= rows
                        dx = ((((dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                    end
                    next_ = ((((id + dx + dy * cols) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if visited[next_]
                        dx = ((((dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                    end
                    px = ((((offsetX + (x + dx + left) * width + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    py = ((((offsetY + (y + dy + top) * height + (height).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    cost = self.cellCost(costs, next_, px, py, borderX, borderY)
                    if cost < 0.0 || (((((dx * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != 0 && (self.cellCost(costs, ((((next_ - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((px - dx * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), py, borderX, borderY) < 0.0 || self.cellCost(costs, ((((next_ - dy * cols) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), px, ((((py - dy * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0))
                        dx = ((((dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                    end
                    d = distances[id] + Math.hypot(((((dx * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((dy * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * cost
                    if distances[next_] != 0.0 && distances[next_] <= d
                        dx = ((((dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                    end
                    distances[next_] = d
                    parent[next_] = id
                    queue.add(Node.new(next_, d + Math.hypot((((((tx - x - dx - left) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((ty - y - dy - top) * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    dx = ((((dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                dy = ((((dy + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        if !(visited[end_])
            return
        end
        route.points.add([route.targetX, route.targetY])
        if end_ != start
            v = parent[end_]
            while v != start
                route.points.add([((((offsetX + ((v).java_rem(cols) + left) * width + (width).java_div(2) - halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((offsetY + ((v).java_idiv(cols) + top) * height + (height).java_div(2) - halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                v = parent[v]
            end
        end
        ::Java::Util::Collections.reverse(route.points)
    end
    

    # throws Exception
    def findRoute(x, y, tx, ty, points)
        if !(self.traversable(x, y)) || !(self.traversable(tx, ty))
            return
        end
        path = @provider.findPath(Math.floorDiv(((((x - @originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @cellWidth) + 0.5, Math.floorDiv(((((y - @originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @cellHeight) + 0.5, Math.floorDiv(((((tx - @originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @cellWidth) + 0.5, Math.floorDiv(((((ty - @originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @cellHeight) + 0.5)
        if path.length == 0
            return
        end
        i = 3
        while i < ((((path.length - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            points.add([((((@originX + (path[i] * (@cellWidth).to_f).java_round_i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((@originY + (path[i + 1] * (@cellHeight).to_f).java_round_i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
            i = ((((i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        points.add([tx, ty])
    end
    

    # throws Exception
    def step(layer, milliseconds, cellWidth, cellHeight, diagonal, speed, acceleration, rotate, rotationSpeed, offset, border, offsetX, offsetY)
        speed = speed.to_f
        acceleration = acceleration.to_f
        rotationSpeed = rotationSpeed.to_f
        offset = offset.to_f
        route = @routes.get(layer)
        if !(@grids.containsKey(layer))
            @grids.put(layer, [[1, cellWidth].max, [1, cellHeight].max, (diagonal ? 1 : 0), border, offsetX, offsetY])
        end
        if route == nil || milliseconds <= 0
            return
        end
        obj = layer.gdObject
        if route.pending
            self.plan(route, layer, [1, cellWidth].max, [1, cellHeight].max, diagonal, border, offsetX, offsetY)
        end
        seconds = (milliseconds).to_f * 0.001
        limitSpeed = @speedLimits.getOrDefault(layer, speed)
        route.speed = (acceleration > 0.0 ? (limitSpeed).java_min(route.speed + acceleration * seconds) : limitSpeed)
        remaining = route.speed * seconds
        while route.next_ < route.points.size() && remaining > 0.0
            point = route.points.get(route.next_)
            dx = (point[0]).to_f - route.x
            dy = (point[1]).to_f - route.y
            distance = Math.hypot(dx, dy)
            if distance > 0.0
                route.heading = ((Math.atan2(dy, dx)) * 180 / Math::PI)
            end
            if rotate && distance > 0.0
                turn = Math.IEEEremainder(route.heading + offset - route.angle, 360)
                limit = rotationSpeed * seconds
                route.angle += (-limit).java_max((turn).java_min(limit))
                obj.setAngle(((((route.angle).java_round).to_i + 32768) % 65536 - 32768), layer)
            end
            if distance <= remaining
                route.x = (point[0]).to_f
                route.y = (point[1]).to_f
                remaining -= distance
                route.next_ = ((((route.next_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            else
                route.x += dx * remaining / distance
                route.y += dy * remaining / distance
                break
            end
        end
        if !(route.points.isEmpty())
            obj.setX((((((route.x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            obj.setY((((((route.y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            layer.updatePosition()
        end
        if route.next_ >= route.points.size()
            @routes.remove(layer)
        end
    end

    def self.factory()
        GDPathMotion.java_static_fields unless @java_static_fields_started
        return defined?(@@factory) ? @@factory : nil
    end

    def self.factory=(value)
        GDPathMotion.java_static_fields unless @java_static_fields_started
        @@factory = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:GRID, ::Java::Lang::JavaLambda.new(lambda do |x, y, tx, ty|
        (Array.new(0, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) }
    end))
            @@factory = ::Java::Lang::JavaLambda.new(lambda do |cells, columns, rows|
        GRID
    end)
            const_set(:EMPTY, GDPathMotion.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:GRID, :EMPTY].include?(name)
            GDPathMotion.java_static_fields
            return GDPathMotion.const_get(name, false) if GDPathMotion.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :Collections, "java/util/Collections" unless const_defined?(:Collections, false); end; end
module ::Java; module Util; autoload :PriorityQueue, "java/util/PriorityQueue" unless const_defined?(:PriorityQueue, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

begin
    GDPathMotion.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

