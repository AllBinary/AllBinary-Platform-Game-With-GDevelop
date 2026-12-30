# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# Inverse-square samples in scene space. Render and collision share the same threshold contour. 
class GDMarchingField
    attr_accessor :cellWidth, :cellHeight, :threshold, :outside, :interpolated, :territoryBorder, :values, :width, :height, :runs, :bounds, :dirty, :hitboxesDirty, :pixels, :fill, :firstRow, :lastRow, :floodQueue

    def jfields_org_allbinary_game_layer_GDMarchingField
        @cellWidth = 0.0 unless instance_variable_defined?(:@cellWidth)
        @cellHeight = 0.0 unless instance_variable_defined?(:@cellHeight)
        @threshold = 1.0
        @outside = false unless instance_variable_defined?(:@outside)
        @interpolated = false unless instance_variable_defined?(:@interpolated)
        @territoryBorder = 19.0
        @values = nil unless instance_variable_defined?(:@values)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @runs = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @bounds = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @dirty = false unless instance_variable_defined?(:@dirty)
        @hitboxesDirty = false unless instance_variable_defined?(:@hitboxesDirty)
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @fill = 0 unless instance_variable_defined?(:@fill)
        @firstRow = 0 unless instance_variable_defined?(:@firstRow)
        @lastRow = 0 unless instance_variable_defined?(:@lastRow)
        @floodQueue = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end
    

    def setFill(red, green, blue, alpha)
        @fill = (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | blue
        @pixels = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @dirty = true
    end
    

    def fillOpacity()
        return ((@fill) & 0xFFFFFFFF) >> ((24) & 31)
    end
    

    def setFillColor(color)
        next_ = (@fill & (0xff000000 - 0x100000000)) | (color & 0xffffff)
        if @fill != next_ && !(self).equal?(GDMarchingField::EMPTY)
            @fill = next_
            @dirty = true
        end
    end
    

    def setFillOpacity(opacity)
        next_ = (@fill & 0xffffff) | ((((([0, [255, opacity].min].max) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000))
        if @fill != next_ && !(self).equal?(GDMarchingField::EMPTY)
            @fill = next_
            @dirty = true
        end
    end
    

    def threshold()
        return @threshold
    end
    

    def cellWidth()
        return @cellWidth
    end
    

    def cellHeight()
        return @cellHeight
    end
    

    def fillOutside()
        return @outside
    end
    

    def setInterpolated(value)
        @interpolated = value
    end
    

    def setThreshold(threshold)
        threshold = threshold.to_f
        if !(self).equal?(GDMarchingField::EMPTY) && @threshold != threshold
            @threshold = threshold
            @dirty = true
            @hitboxesDirty = true
        end
    end
    

    def setFillOutside(value)
        if !(self).equal?(GDMarchingField::EMPTY) && @outside != value
            @outside = value
            @dirty = true
        end
    end
    

    def setCellSize(width, height)
        width = width.to_f
        height = height.to_f
        if (self).equal?(GDMarchingField::EMPTY) || width < 1.0 || height < 1.0 || (width).nan? || (height).nan?
            return
        end
        if width != @cellWidth || height != @cellHeight
            @cellWidth = width
            @cellHeight = height
            if @interpolated
                self.clear()
            end
            @dirty = true
            @hitboxesDirty = true
        end
    end
    

    def valueAt(x, y)
        x = x.to_f
        y = y.to_f
        column = ((x / @cellWidth).floor).java_d2i
        row = ((y / @cellHeight).floor).java_d2i
        if row < 0 || column < 0 || row >= @values.length || column >= @values[0].length
            return 0.0
        end
        if !(@interpolated)
            return @values[row][column]
        end
        if ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.rows() || ((((column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.columns()
            return 0.0
        end
        gridX = x / @cellWidth
        gridY = y / @cellHeight
        weighted = 0.0
        total = 0.0
        v = row
        while v <= ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            u = column
            while u <= ((((column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                distance = Math.hypot((u).to_f - gridX, (v).to_f - gridY)
                if distance == 0.0
                    return @values[v][u]
                end
                weighted += @values[v][u] / distance
                total += 1.0 / distance
                u = ((((u + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            v = ((((v + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return weighted / total
    end
    

    def contains(x, y)
        x = x.to_f
        y = y.to_f
        if @interpolated && @outside
            return self.valueAt(x, y) < @threshold
        end
        return self.valueAt(x, y) > @threshold
    end
    

    def initializeTerritory(border)
        border = border.to_f
        if (self).equal?(GDMarchingField::EMPTY)
            return
        end
        @territoryBorder = border
        self.clear()
        self.stroke(0, 0, @width, 0, border, 1.5, false)
        self.stroke(@width, 0, @width, @height, border, 1.5, false)
        self.stroke(@width, @height, 0, @height, border, 1.5, false)
        self.stroke(0, @height, 0, 0, border, 1.5, false)
        self.draw()
        self.updateHitboxes()
    end
    

    def completion()
        start = @territoryBorder * 1.5
        strideX = ((@width).to_f - 2.0 * start) / 9.0
        strideY = ((@height).to_f - 2.0 * start) / 9.0
        count = 0
        y = 0
        while y < 10
            x = 0
            while x < 10
                if self.valueAt(start + (x).to_f * strideX, start + (y).to_f * strideY) > 1.0
                    count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                x += 1
            end
            y += 1
        end
        return count
    end
    

    def visit(x, y, threshold, fillValue, erase, count)
        threshold = threshold.to_f
        fillValue = fillValue.to_f
        if x < 0 || x >= self.columns() || y < 0 || y >= self.rows()
            return count
        end
        old = @values[y][x]
        if old == fillValue || ((erase ? old <= threshold : old >= threshold))
            return count
        end
        @values[y][x] = fillValue
        @floodQueue[count] = ((((y * self.columns() + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def flood(originX, originY, limit, thickness, cappingRatio, erase)
        originX = originX.to_f
        originY = originY.to_f
        limit = limit.to_f
        thickness = thickness.to_f
        cappingRatio = cappingRatio.to_f
        if (self).equal?(GDMarchingField::EMPTY)
            return
        end
        columns = self.columns()
        rows = self.rows()
        if @floodQueue.length < ((((rows * columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @floodQueue = (Array.new(((((rows * columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        radius = thickness / @cellWidth
        fillValue = (erase ? 0 : (limit).java_max(radius * radius * 1024.0 * 1024.0))
        count = self.visit((((((originX / @cellWidth).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((originY / @cellHeight).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, 0)
        if count == 0
            return
        end
        i = 0
        while i < count
            x = (@floodQueue[i]).java_rem(columns)
            y = (@floodQueue[i]).java_idiv(columns)
            count = self.visit(((((x - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            count = self.visit(((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            count = self.visit(x, ((((y - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            count = self.visit(x, ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            i += 1
        end
        if cappingRatio > 0.0 && thickness > 0.0
            i = 0
            while i < count
                x = (@floodQueue[i]).java_rem(columns)
                y = (@floodQueue[i]).java_idiv(columns)
                if (x > 0 && @values[y][x - 1] != fillValue) || (((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < columns && @values[y][x + 1] != fillValue) || (y > 0 && @values[y - 1][x] != fillValue) || (((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < rows && @values[y + 1][x] != fillValue)
                    self.stroke((x).to_f * @cellWidth, (y).to_f * @cellHeight, (x).to_f * @cellWidth, (y).to_f * @cellHeight, thickness, cappingRatio, erase)
                    @values[y][x] = fillValue
                end
                i += 1
            end
        end
        @dirty = true
        @hitboxesDirty = true
    end
    

    def width()
        return @width
    end
    

    def height()
        return @height
    end
    

    def columns()
        return @values[0].length
    end
    

    def rows()
        return @values.length
    end
    

    def setGridValue(column, row, value)
        value = value.to_f
        if (self).equal?(GDMarchingField::EMPTY) || column < 0 || row < 0 || column >= self.columns() || row >= self.rows()
            return
        end
        if @values[row][column] != value
            @values[row][column] = value
            @dirty = true
            @hitboxesDirty = true
        end
    end
    

    def transform(coefficient, offset)
        coefficient = coefficient.to_f
        offset = offset.to_f
        if (self).equal?(GDMarchingField::EMPTY)
            return
        end
        jfaN73867 = @values
        jfiN73867 = 0
        while jfiN73867 < jfaN73867.length
            row = jfaN73867[jfiN73867]
            jfiN73867 += 1
            x = 0
            while x < row.length
                row[x] = (coefficient == 0.0 ? offset : coefficient * row[x] + offset)
                x += 1
            end
        end
        @dirty = true
        @hitboxesDirty = true
    end
    

    def clamp(minimum, maximum)
        minimum = minimum.to_f
        maximum = maximum.to_f
        if (self).equal?(GDMarchingField::EMPTY)
            return
        end
        jfaN74260 = @values
        jfiN74260 = 0
        while jfiN74260 < jfaN74260.length
            row = jfaN74260[jfiN74260]
            jfiN74260 += 1
            x = 0
            while x < row.length
                row[x] = (minimum).java_max((maximum).java_min(row[x]))
                x += 1
            end
        end
        @dirty = true
        @hitboxesDirty = true
    end
    

    def self.combine(old, value, operation)
        old = old.to_f
        value = value.to_f
        case operation
        when "Addition"
                return old + value
        when "Subtraction"
                return old - value
        when "Multiplication"
                return old * value
        when "Minimum"
                return (old).java_min(value)
        else
                return (old).java_max(value)
        end
    end
    

    def hill(centerX, centerY, height, radius, opacity, cappingRatio, operation)
        centerX = centerX.to_f
        centerY = centerY.to_f
        height = height.to_f
        radius = radius.to_f
        opacity = opacity.to_f
        cappingRatio = cappingRatio.to_f
        if (self).equal?(GDMarchingField::EMPTY) || radius <= 0.0
            return
        end
        peak = (1).java_max(height)
        scale = Math.log(peak) * @cellWidth * @cellWidth / (radius * radius)
        reach = radius * cappingRatio
        firstX = [0, (((centerX - reach) / @cellWidth).floor).java_d2i].max
        lastX = [((((self.columns() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((centerX + reach) / @cellWidth).ceil).java_d2i].min
        firstY = [0, (((centerY - reach) / @cellHeight).floor).java_d2i].max
        lastY = [((((self.rows() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((centerY + reach) / @cellHeight).ceil).java_d2i].min
        y = firstY
        while y <= lastY
            dy = (y).to_f - centerY / @cellHeight
            x = firstX
            while x <= lastX
                dx = (x).to_f - centerX / @cellWidth
                distanceSquared = (1.0 / ((1024 * 1024)).to_f).java_max(dx * dx + dy * dy)
                strength = opacity * peak * Math.exp(-distanceSquared * scale)
                self.setGridValue(x, y, GDMarchingField.combine(@values[y][x], strength, operation))
                x = ((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            y = ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def normal(pointX, pointY, component)
        pointX = pointX.to_f
        pointY = pointY.to_f
        if pointX < 0.0 || pointY < 0.0 || pointX > (@width).to_f || pointY > (@height).to_f
            return 0.0
        end
        if self.rows() < 3 || self.columns() < 3
            return ((component == 2 ? 1 : 0)).to_f
        end
        gridX = (1).java_max((((((self.columns() - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(pointX / @cellWidth))
        gridY = (1).java_max((((((self.rows() - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(pointY / @cellHeight))
        column = (gridX).java_d2i
        row = (gridY).java_d2i
        nx = 0.0
        ny = 0.0
        nz = 0.0
        y = row
        while (y).to_f <= (gridY).ceil
            x = column
            while (x).to_f <= (gridX).ceil
                z = @values[y][x]
                left = @values[y][x - 1] - z
                right = @values[y][x + 1] - z
                top = @values[y - 1][x] - z
                bottom = @values[y + 1][x] - z
                l = (1).java_div(Math.hypot(1, left))
                r = (1).java_div(Math.hypot(1, right))
                t = (1).java_div(Math.hypot(1, top))
                b = (1).java_div(Math.hypot(1, bottom))
                distance = Math.hypot(gridX - (x).to_f, gridY - (y).to_f)
                weight = (distance == 0.0 ? 1 : 1.0 / distance)
                nx += (left * l - right * r) * (t + b) * weight
                ny += (top * t - bottom * b) * (l + r) * weight
                nz += (l + r) * (t + b) * weight
                x = ((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            y = ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        length = Math.sqrt(nx * nx + ny * ny + nz * nz)
        if length == 0.0
            return ((component == 2 ? 1 : 0)).to_f
        end
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length
    end
    

    def merge(source, operation)
        if (self).equal?(GDMarchingField::EMPTY) || source == GDMarchingField::EMPTY
            return
        end
        rows = [@values.length, source.values.length].min
        columns = [@values[0].length, source.values[0].length].min
        row = 0
        while row < rows
            output = @values[row]
            input = source.values[row]
            column = 0
            while column < columns
                old = output[column]
                value = input[column]
                output[column] = GDMarchingField.combine(old, value, operation)
                if output[column] != old
                    @dirty = true
                    @hitboxesDirty = true
                end
                column += 1
            end
            row += 1
        end
    end
    

    def clear()
        columns = ((((1 + (((@width).to_f / @cellWidth).ceil).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        rows = ((((1 + (((@height).to_f / @cellHeight).ceil).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @values.length != rows || @values[0].length != columns
            @values = Array.new(rows) { Array.new(columns, 0.0) }
        else
            jfaN80034 = @values
            jfiN80034 = 0
            while jfiN80034 < jfaN80034.length
                row = jfaN80034[jfiN80034]
                jfiN80034 += 1
                Arrays.fill(row, 0.0)
            end
        end
        @dirty = true
        @hitboxesDirty = true
    end
    

    def initialize(width, height, cellWidth, cellHeight)
        jfields_org_allbinary_game_layer_GDMarchingField
        @width = width
        @height = height
        @cellWidth = ([1, cellWidth].max).to_f
        @cellHeight = ([1, cellHeight].max).to_f
        @values = (java_d1 = ((((1 + (((height).to_f / @cellHeight).ceil).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); java_d2 = ((((1 + (((width).to_f / @cellWidth).ceil).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); Array.new(java_d1) { Array.new(java_d2, 0.0) })
    end
    

    def stroke_j7(startX, startY, endX, endY, radius, cap, erase)
        startX = startX.to_f
        startY = startY.to_f
        endX = endX.to_f
        endY = endY.to_f
        radius = radius.to_f
        cap = cap.to_f
        self.stroke(startX, startY, endX, endY, radius, cap, erase, false)
    end
    

    def stroke_j8(startX, startY, endX, endY, radius, cap, erase, additive)
        startX = startX.to_f
        startY = startY.to_f
        endX = endX.to_f
        endY = endY.to_f
        radius = radius.to_f
        cap = cap.to_f
        if radius <= 0.0 || (self).equal?(GDMarchingField::EMPTY)
            return
        end
        dx = endX - startX
        dy = endY - startY
        length2 = dx * dx + dy * dy
        r2 = radius * radius
        reach = (cap <= 0.0 ? Float::INFINITY : cap * radius)
        firstX = [0, ((((startX).java_min(endX) - reach) / @cellWidth).ceil).java_d2i].max
        lastX = [((((@values[0].length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((startX).java_max(endX) + reach) / @cellWidth).floor).java_d2i].min
        firstY = [0, ((((startY).java_min(endY) - reach) / @cellHeight).ceil).java_d2i].max
        lastY = [((((@values.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((startY).java_max(endY) + reach) / @cellHeight).floor).java_d2i].min
        row = firstY
        while row <= lastY
            y = (row).to_f * @cellHeight - startY
            col = firstX
            while col <= lastX
                x = (col).to_f * @cellWidth - startX
                t = (length2 == 0.0 ? 0 : (0).java_max((1).java_min((x * dx + y * dy) / length2)))
                a = x - t * dx
                b = y - t * dy
                d2 = a * a + b * b
                if cap > 0.0 && d2 > cap * cap * r2
                    col = ((((col + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                old = @values[row][col]
                strength = r2 / (d2).java_max(0.000001)
                value = (erase ? (old).java_min(d2 / r2) : (additive ? old + strength : (old).java_max(strength)))
                if old != value
                    @values[row][col] = value
                    @dirty = true
                    @hitboxesDirty = true
                end
                col = ((((col + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end

    def stroke(*java_overload_args)
        return stroke_j7(*java_overload_args) if java_overload_args.length == 7
        return stroke_j8(*java_overload_args) if java_overload_args.length == 8
        raise ArgumentError, "No method stroke takes #{java_overload_args.length} arguments"
    end
    

    def spans(vertical)
        across = (vertical ? @height : @width)
        along = (vertical ? @width : @height)
        step = (vertical ? @cellHeight : @cellWidth)
        stride = (vertical ? @cellWidth : @cellHeight)
        axis = (vertical ? 1 : 0)
        cells = ((((((vertical ? @values.length : @values[0].length)) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        strips = ((((((vertical ? @values[0].length : @values.length)) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        inverse = !(vertical) && @outside
        result = (Array.new(128, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        size = 0
        offset = 0
        while offset < along
            index = (((offset).to_f / stride)).java_d2i
            if index >= strips
                break
            end
            fraction = (1).java_min((((offset).to_f).java_rem(stride) + 0.5) / stride)
            start = -1
            previous = 0.0
            wasInside = false
            i = 0
            while i <= cells
                lo = (vertical ? @values[i][index] : @values[index][i])
                hi = (vertical ? @values[i][index + 1] : @values[index + 1][i])
                value = lo + (hi - lo) * fraction
                inside = inverse != (value >= @threshold)
                if inside != wasInside || (inside && i == cells)
                    edge = 0
                    if inside && wasInside
                        edge = across
                    elsif i == 0
                        edge = 0
                    else
                        edge = [across, (((((((((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f + (@threshold - previous) / (value - previous)) * step).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    end
                    if inside && !(wasInside)
                        start = edge
                    end
                    wasInside = inside
                    if !(inside) || i == cells
                        if ((((size + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > result.length
                            result = Arrays.copyOf(result, ((((result.length * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        end
                        end_ = (inside ? across : edge)
                        thickness = [2, ((((along - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                        if end_ == start
                            previous = value
                            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                        end
                        if size >= 4 && result[size - 4 + axis] == start && result[size - 2 + axis] == ((((end_ - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && ((((result[size - 3 - axis] + result[size - 1 - axis]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == offset
                            result[size - 1 - axis] = ((((result[size - 1 - axis] + thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            previous = value
                            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                        end
                        (java_aN85842 = result; java_iN85842 = (jp = size; size = ((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN85842[java_iN85842] = (vertical ? offset : start))
                        (java_aN85904 = result; java_iN85904 = (jp = size; size = ((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN85904[java_iN85904] = (vertical ? start : offset))
                        (java_aN85966 = result; java_iN85966 = (jp = size; size = ((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN85966[java_iN85966] = (vertical ? thickness : ((((end_ - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                        (java_aN86041 = result; java_iN86041 = (jp = size; size = ((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN86041[java_iN86041] = (vertical ? ((((end_ - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : thickness))
                    end
                end
                previous = value
                i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            offset = ((((offset + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return Arrays.copyOf(result, size)
    end
    

    def draw()
        if @dirty
            @runs = self.spans(false)
            if @pixels.length > 0
                Arrays.fill(@pixels, 0)
                @firstRow = @height
                @lastRow = 0
                i = 0
                while i < @runs.length
                    top = @runs[i + 1]
                    bottom = ((((top + @runs[i + 3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    @firstRow = [@firstRow, top].min
                    @lastRow = [@lastRow, bottom].max
                    y = top
                    while y < bottom
                        start = ((((@width * y + @runs[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        Arrays.fill(@pixels, start, ((((start + @runs[i + 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @fill)
                        y += 1
                    end
                    i = ((((i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            end
            @dirty = false
        end
    end
    

    def updateHitboxes()
        if @hitboxesDirty
            @bounds = self.spans(true)
            @hitboxesDirty = false
        end
    end
    

    def hitboxes()
        return @bounds
    end
    

    def paintFill(graphics)
        if @lastRow > @firstRow
            graphics.drawRGB(@pixels, ((((@firstRow * @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @width, 0, @firstRow, @width, ((((@lastRow - @firstRow) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), true)
        end
    end
    

    def paint(graphics, image, x, y)
        spans = @runs
        i = 0
        while i < spans.length
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3])
            i = ((((i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDMarchingField.new(0, 0, 1, 1))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDMarchingField.java_static_fields
            return GDMarchingField.const_get(name, false) if GDMarchingField.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDMarchingField.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

