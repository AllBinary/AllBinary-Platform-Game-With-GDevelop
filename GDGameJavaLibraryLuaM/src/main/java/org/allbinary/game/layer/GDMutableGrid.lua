-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDMutableGrid = {}
package.loaded["org.allbinary.game.layer.GDMutableGrid"] = GDMutableGrid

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
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

-- One editable square-tile layer, with shared visual and platform state. 
-- class table GDMutableGrid is declared before the requires
GDMutableGrid.__index = GDMutableGrid
GDMutableGrid.className = "GDMutableGrid"
GDMutableGrid.javaClassName = "org.allbinary.game.layer.GDMutableGrid"

function GDMutableGrid:_init_fields()
    if self.columns_pGDMutableGrid == nil then self.columns_pGDMutableGrid = 0 end
    if self.rows_pGDMutableGrid == nil then self.rows_pGDMutableGrid = 0 end
    if self.size_f_pGDMutableGrid == nil then self.size_f_pGDMutableGrid = 0 end
    if self.stride_pGDMutableGrid == nil then self.stride_pGDMutableGrid = 0 end
    self.ids_pGDMutableGrid = java_typed_array("I", java_new_array(0, 0))
    self.source_pGDMutableGrid = java_typed_array("I", java_new_array(0, 0))
    self.picture_pGDMutableGrid = java_typed_array("I", java_new_array(0, 0))
    self.solid_pGDMutableGrid = java_new_array(false, 0)
    self.bounds = java_typed_array("I", java_new_array(0, 0))
end

function GDMutableGrid._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDMutableGrid._new0(self, ...)
    elseif count == 7 then return GDMutableGrid._new7(self, ...)
    end
    error("No constructor of GDMutableGrid takes " .. count .. " arguments")
end

function GDMutableGrid.new(...)
    local self = setmetatable({}, GDMutableGrid)
    GDMutableGrid._jinit(self, ...)
    return self
end


function GDMutableGrid._new0(self)
    GDMutableGrid._init_fields(self)
    return self
end


function GDMutableGrid._new7(self, map, resource, columns, rows, size, cells, collision)
    GDMutableGrid._init_fields(self)
        self.columns_pGDMutableGrid = columns
        self.rows_pGDMutableGrid = rows
        self.size_f_pGDMutableGrid = size
        local image = GDWorldImage.load(resource)
        self.stride_pGDMutableGrid = image:getWidth()
        self.source_pGDMutableGrid = java_typed_array("I", java_new_array(0, (((self.stride_pGDMutableGrid * image:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        image:getRGB(self.source_pGDMutableGrid, 0, self.stride_pGDMutableGrid, 0, 0, self.stride_pGDMutableGrid, image:getHeight())
        self.solid_pGDMutableGrid = java_new_array(false, (((java_idiv(self.stride_pGDMutableGrid, size) * (java_idiv(image:getHeight(), size))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        for java_i_N66487, token in require("allbinary_java").each(collision:split(",")) do
            if not ((#string.match(token, "^%s*(.-)%s*$") == 0)) then
                do local java_a, java_i = self.solid_pGDMutableGrid, require("java.lang.Integer").parseInt(string.match(token, "^%s*(.-)%s*$")) java_a[java_i + 1] = true end
            end
        end
        self.picture_pGDMutableGrid = java_typed_array("I", java_new_array(0, (((columns * rows * size * size) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        local tokens = cells:split(",")
        if not rawequal((tokens.n or #tokens), (((columns * rows) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
            error(require("java.lang.IllegalArgumentException").new("Bad grid length"), 0)
        end
        self.ids_pGDMutableGrid = java_typed_array("I", java_new_array(0, (tokens.n or #tokens)))
        for i = 0, (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) - 1 do
            self.ids_pGDMutableGrid[i + 1] = require("java.lang.Integer").parseInt(tokens[i + 1])
            self:copyCell(i)
        end
        self:rebuild(map)
    return self
end


function GDMutableGrid:copyCell(at)
        local id = self.ids_pGDMutableGrid[at + 1]
        local across = java_idiv(self.stride_pGDMutableGrid, self.size_f_pGDMutableGrid)
        local from = ((((java_idiv(id, across) * self.stride_pGDMutableGrid + java_irem(id, across)) * self.size_f_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local width = (((self.columns_pGDMutableGrid * self.size_f_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local to = ((((java_idiv(at, self.columns_pGDMutableGrid) * width + java_irem(at, self.columns_pGDMutableGrid)) * self.size_f_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for y = 0, self.size_f_pGDMutableGrid - 1 do
            if id < 0 then
                Arrays.fill(self.picture_pGDMutableGrid, (((to + y * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((to + y * width + self.size_f_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
            else
                table.move(self.source_pGDMutableGrid, ((((from + y * self.stride_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((from + y * self.stride_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + (self.size_f_pGDMutableGrid), ((((to + y * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, self.picture_pGDMutableGrid)
            end
        end
end


function GDMutableGrid:rebuild(map)
        map.worldImage[1]:setFrame(self.picture_pGDMutableGrid)
        local rectangles = java_typed_array("I", java_new_array(0, ((((self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) * 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        local used = 0
        for i = 0, (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) - 1 do
            do
            local id = self.ids_pGDMutableGrid[i + 1]
            if id < 0 or not (self.solid_pGDMutableGrid[id + 1]) then
                goto continue_N68285
            end
            local x = java_irem(i, self.columns_pGDMutableGrid)
            local y = java_idiv(i, self.columns_pGDMutableGrid)
            local left = java_idiv((((x * map.gdObject.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.columns_pGDMutableGrid)
            local top = java_idiv((((y * map.gdObject.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.rows_pGDMutableGrid)
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = left end
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = top end
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (((java_idiv(((((x + 1) * map.gdObject.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.columns_pGDMutableGrid) - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (((java_idiv(((((y + 1) * map.gdObject.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.rows_pGDMutableGrid) - top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end
            end
            ::continue_N68285::
        end
        self.bounds = Arrays.copyOf(rectangles, used)
        map.tileSurfaces = Arrays.copyOf(self.bounds, (self.bounds.n or #self.bounds))
        for r = 0, used - 1, 4 do
            map.tileSurfaces[r + 2 + 1] = (((map.tileSurfaces[r + 2 + 1] + (map.tileSurfaces[r + 1])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            map.tileSurfaces[r + 3 + 1] = (((map.tileSurfaces[r + 3 + 1] + (map.tileSurfaces[r + 1 + 1])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
end


function GDMutableGrid:at(map, cursor)
        local x = (((cursor.gdObject:CenterX() - map.gdObject:X()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = (((cursor.gdObject:CenterY() - map.gdObject:Y()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if x < 0 or y < 0 or x >= map.gdObject.width or y >= map.gdObject.height then
            return -(1)
        end
        return ((((java_idiv((((y * self.rows_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), map.gdObject.height)) * self.columns_pGDMutableGrid + java_idiv((((x * self.columns_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), map.gdObject.width)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDMutableGrid:id(cell)
        return (function() if cell < 0 or cell >= (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) then return -(1) else return self.ids_pGDMutableGrid[cell + 1] end end)()
end


function GDMutableGrid:set(map, cell, value)
        if cell < 0 or cell >= (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) or value < -(1) or value >= (self.solid_pGDMutableGrid.n or #self.solid_pGDMutableGrid) or rawequal(self.ids_pGDMutableGrid[cell + 1], value) then
            return
        end
        self.ids_pGDMutableGrid[cell + 1] = value
        self:copyCell(cell)
        self:rebuild(map)
end


-- throws Exception
function GDMutableGrid:snap(map, cursor, cell)
        if cell < 0 then
            return
        end
        local x = (((map.gdObject:X() + java_idiv(((((2 * (java_irem(cell, self.columns_pGDMutableGrid)) + 1) * map.gdObject.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((2 * self.columns_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = (((map.gdObject:Y() + java_idiv(((((2 * (java_idiv(cell, self.columns_pGDMutableGrid)) + 1) * map.gdObject.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((2 * self.rows_pGDMutableGrid) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        cursor:setPosition((((x - java_idiv(cursor.gdObject.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y - java_idiv(cursor.gdObject.height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), cursor:getZP())
        cursor:updateGDObject(0)
end

GDMutableGrid.EMPTY = GDMutableGrid.new()

return GDMutableGrid

