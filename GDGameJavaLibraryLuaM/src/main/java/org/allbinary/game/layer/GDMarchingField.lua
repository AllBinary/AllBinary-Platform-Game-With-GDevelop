-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDMarchingField = {}
package.loaded["org.allbinary.game.layer.GDMarchingField"] = GDMarchingField

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_round_i(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    return (value // 1) | 0
end

local function java_round_l(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    return (value // 1) | 0
end

local function java_fmax(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / a < 0 then return b end return a end
    if a >= b then return a end
    return b
end

local function java_fmin(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / b < 0 then return b end return a end
    if a <= b then return a end
    return b
end

-- Inverse-square samples in scene space. Render and collision share the same threshold contour. 
-- class table GDMarchingField is declared before the requires
GDMarchingField.__index = GDMarchingField
GDMarchingField.className = "GDMarchingField"
GDMarchingField.javaClassName = "org.allbinary.game.layer.GDMarchingField"

function GDMarchingField:_init_fields()
    if self.cellWidth_f_pGDMarchingField == nil then self.cellWidth_f_pGDMarchingField = 0.0 end
    if self.cellHeight_f_pGDMarchingField == nil then self.cellHeight_f_pGDMarchingField = 0.0 end
    self.threshold_f_pGDMarchingField = 1.0
    if self.outside_pGDMarchingField == nil then self.outside_pGDMarchingField = false end
    if self.interpolated_pGDMarchingField == nil then self.interpolated_pGDMarchingField = false end
    self.territoryBorder_pGDMarchingField = 19.0
    if self.values_pGDMarchingField == nil then self.values_pGDMarchingField = nil end
    if self.width_f_pGDMarchingField == nil then self.width_f_pGDMarchingField = 0 end
    if self.height_f_pGDMarchingField == nil then self.height_f_pGDMarchingField = 0 end
    self.runs_pGDMarchingField = java_typed_array("I", java_new_array(0, 0))
    self.bounds_pGDMarchingField = java_typed_array("I", java_new_array(0, 0))
    if self.dirty_pGDMarchingField == nil then self.dirty_pGDMarchingField = false end
    if self.hitboxesDirty_pGDMarchingField == nil then self.hitboxesDirty_pGDMarchingField = false end
    self.pixels_pGDMarchingField = java_typed_array("I", java_new_array(0, 0))
    if self.fill_pGDMarchingField == nil then self.fill_pGDMarchingField = 0 end
    if self.firstRow_pGDMarchingField == nil then self.firstRow_pGDMarchingField = 0 end
    if self.lastRow_pGDMarchingField == nil then self.lastRow_pGDMarchingField = 0 end
    self.floodQueue_pGDMarchingField = java_typed_array("I", java_new_array(0, 0))
end


function GDMarchingField:setFill(red, green, blue, alpha)
        self.fill_pGDMarchingField = ((((((alpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((red) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((green) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | blue
        self.pixels_pGDMarchingField = java_typed_array("I", java_new_array(0, (((self.width_f_pGDMarchingField * self.height_f_pGDMarchingField) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        self.dirty_pGDMarchingField = true
end


function GDMarchingField:fillOpacity()
        return (((self.fill_pGDMarchingField) & 0xFFFFFFFF) >> ((24) & 31))
end


function GDMarchingField:setFillColor(color)
        local next = (self.fill_pGDMarchingField & (0xff000000 - 0x100000000)) | (color & 0xffffff)
        if not rawequal(self.fill_pGDMarchingField, next) and not rawequal(self, GDMarchingField.EMPTY) then
            self.fill_pGDMarchingField = next
            self.dirty_pGDMarchingField = true
        end
end


function GDMarchingField:setFillOpacity(opacity)
        local next = (self.fill_pGDMarchingField & 0xffffff) | ((((((math.max(0, math.min(255, opacity))) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000))
        if not rawequal(self.fill_pGDMarchingField, next) and not rawequal(self, GDMarchingField.EMPTY) then
            self.fill_pGDMarchingField = next
            self.dirty_pGDMarchingField = true
        end
end


function GDMarchingField:threshold()
        return self.threshold_f_pGDMarchingField
end


function GDMarchingField:cellWidth()
        return self.cellWidth_f_pGDMarchingField
end


function GDMarchingField:cellHeight()
        return self.cellHeight_f_pGDMarchingField
end


function GDMarchingField:fillOutside()
        return self.outside_pGDMarchingField
end


function GDMarchingField:setInterpolated(value)
        self.interpolated_pGDMarchingField = value
end


function GDMarchingField:setThreshold(threshold)
        threshold = threshold + 0.0
        if not rawequal(self, GDMarchingField.EMPTY) and not rawequal(self.threshold_f_pGDMarchingField, threshold) then
            self.threshold_f_pGDMarchingField = threshold
            self.dirty_pGDMarchingField = true
            self.hitboxesDirty_pGDMarchingField = true
        end
end


function GDMarchingField:setFillOutside(value)
        if not rawequal(self, GDMarchingField.EMPTY) and not rawequal(self.outside_pGDMarchingField, value) then
            self.outside_pGDMarchingField = value
            self.dirty_pGDMarchingField = true
        end
end


function GDMarchingField:setCellSize(width, height)
        width = width + 0.0
        height = height + 0.0
        if rawequal(self, GDMarchingField.EMPTY) or width < 1.0 or height < 1.0 or (width ~= width) or (height ~= height) then
            return
        end
        if not rawequal(width, self.cellWidth_f_pGDMarchingField) or not rawequal(height, self.cellHeight_f_pGDMarchingField) then
            self.cellWidth_f_pGDMarchingField = width
            self.cellHeight_f_pGDMarchingField = height
            if self.interpolated_pGDMarchingField then
                self:clear()
            end
            self.dirty_pGDMarchingField = true
            self.hitboxesDirty_pGDMarchingField = true
        end
end


function GDMarchingField:valueAt(x, y)
        x = x + 0.0
        y = y + 0.0
        local column = java_int(math.floor(x / self.cellWidth_f_pGDMarchingField))
        local row = java_int(math.floor(y / self.cellHeight_f_pGDMarchingField))
        if row < 0 or column < 0 or row >= (self.values_pGDMarchingField.n or #self.values_pGDMarchingField) or column >= (self.values_pGDMarchingField[1].n or #self.values_pGDMarchingField[1]) then
            return 0.0
        end
        if not (self.interpolated_pGDMarchingField) then
            return self.values_pGDMarchingField[row + 1][column + 1]
        end
        if (((row + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= self:rows() or (((column + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= self:columns() then
            return 0.0
        end
        local gridX = x / self.cellWidth_f_pGDMarchingField
        local gridY = y / self.cellHeight_f_pGDMarchingField
        local weighted = 0.0
        local total = 0.0
        for v = row, (((row + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) do
            for u = column, (((column + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) do
                local distance = require("java.lang.Math").hypot((u + 0.0) - gridX, (v + 0.0) - gridY)
                if rawequal(distance, 0.0) then
                    return self.values_pGDMarchingField[v + 1][u + 1]
                end
                weighted = weighted + (self.values_pGDMarchingField[v + 1][u + 1] / distance)
                total = total + (1.0 / distance)
            end
        end
        return weighted / total
end


function GDMarchingField:contains(x, y)
        x = x + 0.0
        y = y + 0.0
        if self.interpolated_pGDMarchingField and self.outside_pGDMarchingField then
            return self:valueAt(x, y) < self.threshold_f_pGDMarchingField
        end
        return self:valueAt(x, y) > self.threshold_f_pGDMarchingField
end


function GDMarchingField:initializeTerritory(border)
        border = border + 0.0
        if rawequal(self, GDMarchingField.EMPTY) then
            return
        end
        self.territoryBorder_pGDMarchingField = border
        self:clear()
        self:stroke(0, 0, self.width_f_pGDMarchingField, 0, border, 1.5, false)
        self:stroke(self.width_f_pGDMarchingField, 0, self.width_f_pGDMarchingField, self.height_f_pGDMarchingField, border, 1.5, false)
        self:stroke(self.width_f_pGDMarchingField, self.height_f_pGDMarchingField, 0, self.height_f_pGDMarchingField, border, 1.5, false)
        self:stroke(0, self.height_f_pGDMarchingField, 0, 0, border, 1.5, false)
        self:draw()
        self:updateHitboxes()
end


function GDMarchingField:completion()
        local start = self.territoryBorder_pGDMarchingField * 1.5
        local strideX = ((self.width_f_pGDMarchingField + 0.0) - 2.0 * start) / 9.0
        local strideY = ((self.height_f_pGDMarchingField + 0.0) - 2.0 * start) / 9.0
        local count = 0
        for y = 0, 10 - 1 do
            for x = 0, 10 - 1 do
                if self:valueAt(start + (x + 0.0) * strideX, start + (y + 0.0) * strideY) > 1.0 then
                    count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        return count
end


function GDMarchingField:visit(x, y, threshold, fillValue, erase, count)
        threshold = threshold + 0.0
        fillValue = fillValue + 0.0
        if x < 0 or x >= self:columns() or y < 0 or y >= self:rows() then
            return count
        end
        local old = self.values_pGDMarchingField[y + 1][x + 1]
        if rawequal(old, fillValue) or ((function() if erase then return old <= threshold else return old >= threshold end end)()) then
            return count
        end
        self.values_pGDMarchingField[y + 1][x + 1] = fillValue
        self.floodQueue_pGDMarchingField[count + 1] = (((y * self:columns() + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return (((count + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDMarchingField:flood(originX, originY, limit, thickness, cappingRatio, erase)
        originX = originX + 0.0
        originY = originY + 0.0
        limit = limit + 0.0
        thickness = thickness + 0.0
        cappingRatio = cappingRatio + 0.0
        if rawequal(self, GDMarchingField.EMPTY) then
            return
        end
        local columns = self:columns()
        local rows = self:rows()
        if (self.floodQueue_pGDMarchingField.n or #self.floodQueue_pGDMarchingField) < (((rows * columns) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
            self.floodQueue_pGDMarchingField = java_typed_array("I", java_new_array(0, (((rows * columns) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        end
        local radius = thickness / self.cellWidth_f_pGDMarchingField
        local fillValue = (function() if erase then return 0 else return java_fmax(limit, radius * radius * 1024.0 * 1024.0) end end)()
        local count = self:visit((((java_round_l(originX / self.cellWidth_f_pGDMarchingField)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(originY / self.cellHeight_f_pGDMarchingField)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, 0)
        if rawequal(count, 0) then
            return
        end
        do
            local i = 0
            while i < count do
            local x = java_irem(self.floodQueue_pGDMarchingField[i + 1], columns)
            local y = java_idiv(self.floodQueue_pGDMarchingField[i + 1], columns)
            count = self:visit((((x - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            count = self:visit((((x + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            count = self:visit(x, (((y - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            count = self:visit(x, (((y + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        if cappingRatio > 0.0 and thickness > 0.0 then
            for i = 0, count - 1 do
                local x = java_irem(self.floodQueue_pGDMarchingField[i + 1], columns)
                local y = java_idiv(self.floodQueue_pGDMarchingField[i + 1], columns)
                if (x > 0 and not rawequal(self.values_pGDMarchingField[y + 1][x - 1 + 1], fillValue)) or ((((x + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < columns and not rawequal(self.values_pGDMarchingField[y + 1][x + 1 + 1], fillValue)) or (y > 0 and not rawequal(self.values_pGDMarchingField[y - 1 + 1][x + 1], fillValue)) or ((((y + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < rows and not rawequal(self.values_pGDMarchingField[y + 1 + 1][x + 1], fillValue)) then
                    self:stroke((x + 0.0) * self.cellWidth_f_pGDMarchingField, (y + 0.0) * self.cellHeight_f_pGDMarchingField, (x + 0.0) * self.cellWidth_f_pGDMarchingField, (y + 0.0) * self.cellHeight_f_pGDMarchingField, thickness, cappingRatio, erase)
                    self.values_pGDMarchingField[y + 1][x + 1] = fillValue
                end
            end
        end
        self.dirty_pGDMarchingField = true
        self.hitboxesDirty_pGDMarchingField = true
end


function GDMarchingField:width()
        return self.width_f_pGDMarchingField
end


function GDMarchingField:height()
        return self.height_f_pGDMarchingField
end


function GDMarchingField:columns()
        return (self.values_pGDMarchingField[1].n or #self.values_pGDMarchingField[1])
end


function GDMarchingField:rows()
        return (self.values_pGDMarchingField.n or #self.values_pGDMarchingField)
end


function GDMarchingField:setGridValue(column, row, value)
        value = value + 0.0
        if rawequal(self, GDMarchingField.EMPTY) or column < 0 or row < 0 or column >= self:columns() or row >= self:rows() then
            return
        end
        if not rawequal(self.values_pGDMarchingField[row + 1][column + 1], value) then
            self.values_pGDMarchingField[row + 1][column + 1] = value
            self.dirty_pGDMarchingField = true
            self.hitboxesDirty_pGDMarchingField = true
        end
end


function GDMarchingField:transform(coefficient, offset)
        coefficient = coefficient + 0.0
        offset = offset + 0.0
        if rawequal(self, GDMarchingField.EMPTY) then
            return
        end
        for java_i_N73867, row in require("allbinary_java").each(self.values_pGDMarchingField) do
            for x = 0, (row.n or #row) - 1 do
                row[x + 1] = (function() if rawequal(coefficient, 0.0) then return offset else return coefficient * row[x + 1] + offset end end)()
            end
        end
        self.dirty_pGDMarchingField = true
        self.hitboxesDirty_pGDMarchingField = true
end


function GDMarchingField:clamp(minimum, maximum)
        minimum = minimum + 0.0
        maximum = maximum + 0.0
        if rawequal(self, GDMarchingField.EMPTY) then
            return
        end
        for java_i_N74260, row in require("allbinary_java").each(self.values_pGDMarchingField) do
            for x = 0, (row.n or #row) - 1 do
                row[x + 1] = java_fmax(minimum, java_fmin(maximum, row[x + 1]))
            end
        end
        self.dirty_pGDMarchingField = true
        self.hitboxesDirty_pGDMarchingField = true
end


function GDMarchingField.combine(old, value, operation)
        old = old + 0.0
        value = value + 0.0
        do
            local switch_value = operation
            if switch_value == "Addition" then
                return old + value
            elseif switch_value == "Subtraction" then
                return old - value
            elseif switch_value == "Multiplication" then
                return old * value
            elseif switch_value == "Minimum" then
                return java_fmin(old, value)
            else
                return java_fmax(old, value)
            end
            ::switch_N74614::
        end
end


function GDMarchingField:hill(centerX, centerY, height, radius, opacity, cappingRatio, operation)
        centerX = centerX + 0.0
        centerY = centerY + 0.0
        height = height + 0.0
        radius = radius + 0.0
        opacity = opacity + 0.0
        cappingRatio = cappingRatio + 0.0
        if rawequal(self, GDMarchingField.EMPTY) or radius <= 0.0 then
            return
        end
        local peak = java_fmax(1, height)
        local scale = math.log(peak) * self.cellWidth_f_pGDMarchingField * self.cellWidth_f_pGDMarchingField / (radius * radius)
        local reach = radius * cappingRatio
        local firstX = math.max(0, java_int(math.floor((centerX - reach) / self.cellWidth_f_pGDMarchingField)))
        local lastX = math.min((((self:columns() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_int(math.ceil((centerX + reach) / self.cellWidth_f_pGDMarchingField)))
        local firstY = math.max(0, java_int(math.floor((centerY - reach) / self.cellHeight_f_pGDMarchingField)))
        local lastY = math.min((((self:rows() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_int(math.ceil((centerY + reach) / self.cellHeight_f_pGDMarchingField)))
        for y = firstY, lastY do
            local dy = (y + 0.0) - centerY / self.cellHeight_f_pGDMarchingField
            for x = firstX, lastX do
                local dx = (x + 0.0) - centerX / self.cellWidth_f_pGDMarchingField
                local distanceSquared = java_fmax(1.0 / ((1024 * 1024) + 0.0), dx * dx + dy * dy)
                local strength = opacity * peak * math.exp(-(distanceSquared) * scale)
                self:setGridValue(x, y, GDMarchingField.combine(self.values_pGDMarchingField[y + 1][x + 1], strength, operation))
            end
        end
end


function GDMarchingField:normal(pointX, pointY, component)
        pointX = pointX + 0.0
        pointY = pointY + 0.0
        if pointX < 0.0 or pointY < 0.0 or pointX > (self.width_f_pGDMarchingField + 0.0) or pointY > (self.height_f_pGDMarchingField + 0.0) then
            return 0.0
        end
        if self:rows() < 3 or self:columns() < 3 then
            return ((function() if rawequal(component, 2) then return 1 else return 0 end end)() + 0.0)
        end
        local gridX = java_fmax(1, java_fmin((((self:columns() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), pointX / self.cellWidth_f_pGDMarchingField))
        local gridY = java_fmax(1, java_fmin((((self:rows() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), pointY / self.cellHeight_f_pGDMarchingField))
        local column = java_int(gridX)
        local row = java_int(gridY)
        local nx = 0.0
        local ny = 0.0
        local nz = 0.0
        for y = row, math.ceil(gridY) do
            for x = column, math.ceil(gridX) do
                local z = self.values_pGDMarchingField[y + 1][x + 1]
                local left = self.values_pGDMarchingField[y + 1][x - 1 + 1] - z
                local right = self.values_pGDMarchingField[y + 1][x + 1 + 1] - z
                local top = self.values_pGDMarchingField[y - 1 + 1][x + 1] - z
                local bottom = self.values_pGDMarchingField[y + 1 + 1][x + 1] - z
                local l = 1.0 / require("java.lang.Math").hypot(1, left)
                local r = 1.0 / require("java.lang.Math").hypot(1, right)
                local t = 1.0 / require("java.lang.Math").hypot(1, top)
                local b = 1.0 / require("java.lang.Math").hypot(1, bottom)
                local distance = require("java.lang.Math").hypot(gridX - (x + 0.0), gridY - (y + 0.0))
                local weight = (function() if rawequal(distance, 0.0) then return 1 else return 1.0 / distance end end)()
                nx = nx + ((left * l - right * r) * (t + b) * weight)
                ny = ny + ((top * t - bottom * b) * (l + r) * weight)
                nz = nz + ((l + r) * (t + b) * weight)
            end
        end
        local length = math.sqrt(nx * nx + ny * ny + nz * nz)
        if rawequal(length, 0.0) then
            return ((function() if rawequal(component, 2) then return 1 else return 0 end end)() + 0.0)
        end
        return ((function() if rawequal(component, 0) then return nx else return (function() if rawequal(component, 1) then return ny else return nz end end)() end end)()) / length
end


function GDMarchingField:merge(source, operation)
        if rawequal(self, GDMarchingField.EMPTY) or rawequal(source, GDMarchingField.EMPTY) then
            return
        end
        local rows = math.min((self.values_pGDMarchingField.n or #self.values_pGDMarchingField), (source.values_pGDMarchingField.n or #source.values_pGDMarchingField))
        local columns = math.min((self.values_pGDMarchingField[1].n or #self.values_pGDMarchingField[1]), (source.values_pGDMarchingField[1].n or #source.values_pGDMarchingField[1]))
        for row = 0, rows - 1 do
            local output = self.values_pGDMarchingField[row + 1]
            local input = source.values_pGDMarchingField[row + 1]
            for column = 0, columns - 1 do
                local old = output[column + 1]
                local value = input[column + 1]
                output[column + 1] = GDMarchingField.combine(old, value, operation)
                if not rawequal(output[column + 1], old) then
                    self.dirty_pGDMarchingField = true
                    self.hitboxesDirty_pGDMarchingField = true
                end
            end
        end
end


function GDMarchingField:clear()
        local columns = (((1 + java_int(math.ceil((self.width_f_pGDMarchingField + 0.0) / self.cellWidth_f_pGDMarchingField))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local rows = (((1 + java_int(math.ceil((self.height_f_pGDMarchingField + 0.0) / self.cellHeight_f_pGDMarchingField))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if not rawequal((self.values_pGDMarchingField.n or #self.values_pGDMarchingField), rows) or not rawequal((self.values_pGDMarchingField[1].n or #self.values_pGDMarchingField[1]), columns) then
            self.values_pGDMarchingField = java_new_array(0.0, rows, columns)
        else
            for java_i_N80034, row in require("allbinary_java").each(self.values_pGDMarchingField) do
                Arrays.fill(row, 0.0)
            end
        end
        self.dirty_pGDMarchingField = true
        self.hitboxesDirty_pGDMarchingField = true
end


function GDMarchingField._jinit(self, width, height, cellWidth, cellHeight)
    GDMarchingField._init_fields(self)
        self.width_f_pGDMarchingField = width
        self.height_f_pGDMarchingField = height
        self.cellWidth_f_pGDMarchingField = (math.max(1, cellWidth) + 0.0)
        self.cellHeight_f_pGDMarchingField = (math.max(1, cellHeight) + 0.0)
        self.values_pGDMarchingField = java_new_array(0.0, (((1 + java_int(math.ceil((height + 0.0) / self.cellHeight_f_pGDMarchingField))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((1 + java_int(math.ceil((width + 0.0) / self.cellWidth_f_pGDMarchingField))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return self
end

function GDMarchingField.new(...)
    local self = setmetatable({}, GDMarchingField)
    GDMarchingField._jinit(self, ...)
    return self
end


function GDMarchingField:stroke_j7(startX, startY, endX, endY, radius, cap, erase)
        startX = startX + 0.0
        startY = startY + 0.0
        endX = endX + 0.0
        endY = endY + 0.0
        radius = radius + 0.0
        cap = cap + 0.0
        self:stroke(startX, startY, endX, endY, radius, cap, erase, false)
end


function GDMarchingField:stroke_j8(startX, startY, endX, endY, radius, cap, erase, additive)
        startX = startX + 0.0
        startY = startY + 0.0
        endX = endX + 0.0
        endY = endY + 0.0
        radius = radius + 0.0
        cap = cap + 0.0
        if radius <= 0.0 or rawequal(self, GDMarchingField.EMPTY) then
            return
        end
        local dx = endX - startX
        local dy = endY - startY
        local length2 = dx * dx + dy * dy
        local r2 = radius * radius
        local reach = ((function() if cap <= 0.0 then return require("java.lang.Double").POSITIVE_INFINITY else return cap * radius end end)() + 0.0)
        local firstX = math.max(0, java_int(math.ceil((java_fmin(startX, endX) - reach) / self.cellWidth_f_pGDMarchingField)))
        local lastX = math.min((self.values_pGDMarchingField[1].n or #self.values_pGDMarchingField[1]) - 1, java_int(math.floor((java_fmax(startX, endX) + reach) / self.cellWidth_f_pGDMarchingField)))
        local firstY = math.max(0, java_int(math.ceil((java_fmin(startY, endY) - reach) / self.cellHeight_f_pGDMarchingField)))
        local lastY = math.min((self.values_pGDMarchingField.n or #self.values_pGDMarchingField) - 1, java_int(math.floor((java_fmax(startY, endY) + reach) / self.cellHeight_f_pGDMarchingField)))
        for row = firstY, lastY do
            local y = (row + 0.0) * self.cellHeight_f_pGDMarchingField - startY
            for col = firstX, lastX do
                do
                local x = (col + 0.0) * self.cellWidth_f_pGDMarchingField - startX
                local t = (function() if rawequal(length2, 0.0) then return 0 else return java_fmax(0, java_fmin(1, (x * dx + y * dy) / length2)) end end)()
                local a = x - t * dx
                local b = y - t * dy
                local d2 = a * a + b * b
                if cap > 0.0 and d2 > cap * cap * r2 then
                    goto continue_N82029
                end
                local old = self.values_pGDMarchingField[row + 1][col + 1]
                local strength = r2 / java_fmax(d2, 0.000001)
                local value = (function() if erase then return java_fmin(old, d2 / r2) else return (function() if additive then return old + strength else return java_fmax(old, strength) end end)() end end)()
                if not rawequal(old, value) then
                    self.values_pGDMarchingField[row + 1][col + 1] = value
                    self.dirty_pGDMarchingField = true
                    self.hitboxesDirty_pGDMarchingField = true
                end
                end
                ::continue_N82029::
            end
        end
end
function GDMarchingField:stroke(...)
    local count = select("#", ...)
    if count == 7 then return self:stroke_j7(...) end
    if count == 8 then return self:stroke_j8(...) end
    error("No method stroke takes " .. count .. " arguments")
end
GDMarchingField.stroke__jdispatcher = GDMarchingField.stroke


function GDMarchingField:spans(vertical)
        local across = (function() if vertical then return self.height_f_pGDMarchingField else return self.width_f_pGDMarchingField end end)()
        local along = (function() if vertical then return self.width_f_pGDMarchingField else return self.height_f_pGDMarchingField end end)()
        local step = (function() if vertical then return self.cellHeight_f_pGDMarchingField else return self.cellWidth_f_pGDMarchingField end end)()
        local stride = (function() if vertical then return self.cellWidth_f_pGDMarchingField else return self.cellHeight_f_pGDMarchingField end end)()
        local axis = (function() if vertical then return 1 else return 0 end end)()
        local cells = ((function() if vertical then return (self.values_pGDMarchingField.n or #self.values_pGDMarchingField) else return (self.values_pGDMarchingField[1].n or #self.values_pGDMarchingField[1]) end end)()) - 1
        local strips = ((function() if vertical then return (self.values_pGDMarchingField[1].n or #self.values_pGDMarchingField[1]) else return (self.values_pGDMarchingField.n or #self.values_pGDMarchingField) end end)()) - 1
        local inverse = not (vertical) and self.outside_pGDMarchingField
        local result = java_typed_array("I", java_new_array(0, 128))
        local size = 0
        for offset = 0, along - 1, 2 do
            local index = java_int(((offset + 0.0) / stride))
            if index >= strips then
                break
            end
            local fraction = java_fmin(1, (java_fmod((offset + 0.0), stride) + 0.5) / stride)
            local start = -(1)
            local previous = 0.0
            local wasInside = false
            for i = 0, cells do
                do
                local lo = (function() if vertical then return self.values_pGDMarchingField[i + 1][index + 1] else return self.values_pGDMarchingField[index + 1][i + 1] end end)()
                local hi = (function() if vertical then return self.values_pGDMarchingField[i + 1][index + 1 + 1] else return self.values_pGDMarchingField[index + 1 + 1][i + 1] end end)()
                local value = lo + (hi - lo) * fraction
                local inside = not rawequal(inverse, (value >= self.threshold_f_pGDMarchingField))
                if not rawequal(inside, wasInside) or (inside and rawequal(i, cells)) then
                    local edge = 0
                    if inside and wasInside then
                        edge = across
                    elseif rawequal(i, 0) then
                        edge = 0
                    else
                        edge = math.min(across, (((java_round_l(((i - 1 + 0.0) + (self.threshold_f_pGDMarchingField - previous) / (value - previous)) * step)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                    if inside and not (wasInside) then
                        start = edge
                    end
                    wasInside = inside
                    if not (inside) or rawequal(i, cells) then
                        if (((size + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > (result.n or #result) then
                            result = Arrays.copyOf(result, ((((result.n or #result) * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        end
                        local end_ = (function() if inside then return across else return edge end end)()
                        local thickness = math.min(2, (((along - offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        if rawequal(end_, start) then
                            previous = value
                            goto continue_N84247
                        end
                        if size >= 4 and rawequal(result[size - 4 + axis + 1], start) and rawequal(result[size - 2 + axis + 1], (((end_ - start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) and rawequal((((result[size - 3 - axis + 1] + result[size - 1 - axis + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), offset) then
                            result[size - 1 - axis + 1] = (((result[size - 1 - axis + 1] + (thickness)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                            previous = value
                            goto continue_N84247
                        end
                        do local java_a, java_i = result, (function() local java_v = size size = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (function() if vertical then return offset else return start end end)() end
                        do local java_a, java_i = result, (function() local java_v = size size = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (function() if vertical then return start else return offset end end)() end
                        do local java_a, java_i = result, (function() local java_v = size size = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (function() if vertical then return thickness else return (((end_ - start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)() end
                        do local java_a, java_i = result, (function() local java_v = size size = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (function() if vertical then return (((end_ - start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return thickness end end)() end
                    end
                end
                previous = value
                end
                ::continue_N84247::
            end
        end
        return Arrays.copyOf(result, size)
end


function GDMarchingField:draw()
        if self.dirty_pGDMarchingField then
            self.runs_pGDMarchingField = self:spans(false)
            if (self.pixels_pGDMarchingField.n or #self.pixels_pGDMarchingField) > 0 then
                Arrays.fill(self.pixels_pGDMarchingField, 0)
                self.firstRow_pGDMarchingField = self.height_f_pGDMarchingField
                self.lastRow_pGDMarchingField = 0
                for i = 0, (self.runs_pGDMarchingField.n or #self.runs_pGDMarchingField) - 1, 4 do
                    local top = self.runs_pGDMarchingField[i + 1 + 1]
                    local bottom = (((top + self.runs_pGDMarchingField[i + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    self.firstRow_pGDMarchingField = math.min(self.firstRow_pGDMarchingField, top)
                    self.lastRow_pGDMarchingField = math.max(self.lastRow_pGDMarchingField, bottom)
                    for y = top, bottom - 1 do
                        local start = (((self.width_f_pGDMarchingField * y + self.runs_pGDMarchingField[i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        Arrays.fill(self.pixels_pGDMarchingField, start, (((start + self.runs_pGDMarchingField[i + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.fill_pGDMarchingField)
                    end
                end
            end
            self.dirty_pGDMarchingField = false
        end
end


function GDMarchingField:updateHitboxes()
        if self.hitboxesDirty_pGDMarchingField then
            self.bounds_pGDMarchingField = self:spans(true)
            self.hitboxesDirty_pGDMarchingField = false
        end
end


function GDMarchingField:hitboxes()
        return self.bounds_pGDMarchingField
end


function GDMarchingField:paintFill(graphics)
        if self.lastRow_pGDMarchingField > self.firstRow_pGDMarchingField then
            graphics:drawRGB(self.pixels_pGDMarchingField, (((self.firstRow_pGDMarchingField * self.width_f_pGDMarchingField) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.width_f_pGDMarchingField, 0, self.firstRow_pGDMarchingField, self.width_f_pGDMarchingField, (((self.lastRow_pGDMarchingField - self.firstRow_pGDMarchingField) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), true)
        end
end


function GDMarchingField:paint(graphics, image, x, y)
        local spans = self.runs_pGDMarchingField
        for i = 0, (spans.n or #spans) - 1, 4 do
            image:region(graphics, x, y, spans[i + 1], spans[i + 1 + 1], spans[i + 2 + 1], spans[i + 3 + 1])
        end
end

GDMarchingField.EMPTY = GDMarchingField.new(0, 0, 1, 1)

return GDMarchingField

