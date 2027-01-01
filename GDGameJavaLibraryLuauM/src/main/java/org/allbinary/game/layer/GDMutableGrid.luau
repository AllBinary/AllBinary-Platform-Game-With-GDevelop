--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDMutableGrid = {}
JR.loaded["org.allbinary.game.layer.GDMutableGrid"] = GDMutableGrid

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local System = JR.java_lazy("java.lang.System")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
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

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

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
        self.source_pGDMutableGrid = java_typed_array("I", java_new_array(0, luau_imul(self.stride_pGDMutableGrid, image:getHeight())))
        image:getRGB(self.source_pGDMutableGrid, 0, self.stride_pGDMutableGrid, 0, 0, self.stride_pGDMutableGrid, image:getHeight())
        self.solid_pGDMutableGrid = java_new_array(false, luau_imul(luau_idiv(self.stride_pGDMutableGrid, size), (luau_idiv(image:getHeight(), size))))
        for java_i_N66487, token in JR.each(collision:split(",")) do
            if not ((#string.match(token, "^%s*(.-)%s*$") == 0)) then
                do local java_a, java_i = self.solid_pGDMutableGrid, JR.parse_int(JR.parse_args(string.match(token, "^%s*(.-)%s*$"))) java_a[java_i + 1] = true end
            end
        end
        self.picture_pGDMutableGrid = java_typed_array("I", java_new_array(0, luau_imul(luau_imul(luau_imul(columns, rows), size), size)))
        local tokens = cells:split(",")
        if (tokens.n or #tokens) ~= luau_imul(columns, rows) then
            error(require("java.lang.IllegalArgumentException").new("Bad grid length"), 0)
        end
        self.ids_pGDMutableGrid = java_typed_array("I", java_new_array(0, (tokens.n or #tokens)))
        for i = 0, (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) - 1 do
            self.ids_pGDMutableGrid[i + 1] = JR.parse_int(JR.parse_args(tokens[i + 1]))
            self:copyCell(i)
        end
        self:rebuild(map)
    return self
end


function GDMutableGrid:copyCell(at)
        local id = self.ids_pGDMutableGrid[at + 1]
        local across = luau_idiv(self.stride_pGDMutableGrid, self.size_f_pGDMutableGrid)
        local from = luau_imul((luau_imul(luau_idiv(id, across), self.stride_pGDMutableGrid) + luau_irem(id, across)), self.size_f_pGDMutableGrid)
        local width = luau_imul(self.columns_pGDMutableGrid, self.size_f_pGDMutableGrid)
        local to = luau_imul((luau_imul(luau_idiv(at, self.columns_pGDMutableGrid), width) + luau_irem(at, self.columns_pGDMutableGrid)), self.size_f_pGDMutableGrid)
        do
            local y = 0
            while y < self.size_f_pGDMutableGrid do
            if id < 0 then
                Arrays.fill(self.picture_pGDMutableGrid, (((to + luau_imul(y, width)) + 2147483648) % 4294967296 - 2147483648), (((to + luau_imul(y, width) + self.size_f_pGDMutableGrid) + 2147483648) % 4294967296 - 2147483648), 0)
            else
                table.move(self.source_pGDMutableGrid, ((((from + luau_imul(y, self.stride_pGDMutableGrid)) + 2147483648) % 4294967296 - 2147483648)) + 1, ((((from + luau_imul(y, self.stride_pGDMutableGrid)) + 2147483648) % 4294967296 - 2147483648)) + (self.size_f_pGDMutableGrid), ((((to + luau_imul(y, width)) + 2147483648) % 4294967296 - 2147483648)) + 1, self.picture_pGDMutableGrid)
            end
            y = y + (1)
            end
        end
end


function GDMutableGrid:rebuild(map)
        map.worldImage[1]:setFrame(self.picture_pGDMutableGrid)
        local rectangles = java_typed_array("I", java_new_array(0, ((((self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) * 4) + 2147483648) % 4294967296 - 2147483648)))
        local used = 0
        for i = 0, (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) - 1 do
            local id = self.ids_pGDMutableGrid[i + 1]
            if id < 0 or not (self.solid_pGDMutableGrid[id + 1]) then
                continue
            end
            local x = luau_irem(i, self.columns_pGDMutableGrid)
            local y = luau_idiv(i, self.columns_pGDMutableGrid)
            local left = luau_idiv(luau_imul(x, map.gdObject.width), self.columns_pGDMutableGrid)
            local top = luau_idiv(luau_imul(y, map.gdObject.height), self.rows_pGDMutableGrid)
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() java_a[java_i + 1] = left end
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() java_a[java_i + 1] = top end
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() java_a[java_i + 1] = (((luau_idiv(luau_imul((x + 1), map.gdObject.width), self.columns_pGDMutableGrid) - left) + 2147483648) % 4294967296 - 2147483648) end
            do local java_a, java_i = rectangles, (function() local java_v = used used = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() java_a[java_i + 1] = (((luau_idiv(luau_imul((y + 1), map.gdObject.height), self.rows_pGDMutableGrid) - top) + 2147483648) % 4294967296 - 2147483648) end
        end
        self.bounds = Arrays.copyOf(rectangles, used)
        map.tileSurfaces = Arrays.copyOf(self.bounds, (self.bounds.n or #self.bounds))
        for r = 0, used - 1, 4 do
            map.tileSurfaces[r + 2 + 1] = (((map.tileSurfaces[r + 2 + 1] + (map.tileSurfaces[r + 1])) + 2147483648) % 4294967296 - 2147483648)
            map.tileSurfaces[r + 3 + 1] = (((map.tileSurfaces[r + 3 + 1] + (map.tileSurfaces[r + 1 + 1])) + 2147483648) % 4294967296 - 2147483648)
        end
end


function GDMutableGrid:at(map, cursor)
        local x = (((cursor.gdObject:CenterX() - map.gdObject:X()) + 2147483648) % 4294967296 - 2147483648)
        local y = (((cursor.gdObject:CenterY() - map.gdObject:Y()) + 2147483648) % 4294967296 - 2147483648)
        if x < 0 or y < 0 or x >= map.gdObject.width or y >= map.gdObject.height then
            return -(1)
        end
        return (((luau_imul((luau_idiv(luau_imul(y, self.rows_pGDMutableGrid), map.gdObject.height)), self.columns_pGDMutableGrid) + luau_idiv(luau_imul(x, self.columns_pGDMutableGrid), map.gdObject.width)) + 2147483648) % 4294967296 - 2147483648)
end


function GDMutableGrid:id(cell)
        return (function() if cell < 0 or cell >= (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) then return -(1) else return self.ids_pGDMutableGrid[cell + 1] end end)()
end


function GDMutableGrid:set(map, cell, value)
        if cell < 0 or cell >= (self.ids_pGDMutableGrid.n or #self.ids_pGDMutableGrid) or value < -(1) or value >= (self.solid_pGDMutableGrid.n or #self.solid_pGDMutableGrid) or self.ids_pGDMutableGrid[cell + 1] == value then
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
        local x = (((map.gdObject:X() + luau_idiv(luau_imul((2 * (luau_irem(cell, self.columns_pGDMutableGrid)) + 1), map.gdObject.width), ((((2 * self.columns_pGDMutableGrid) + 2147483648) % 4294967296 - 2147483648)))) + 2147483648) % 4294967296 - 2147483648)
        local y = (((map.gdObject:Y() + luau_idiv(luau_imul((2 * (luau_idiv(cell, self.columns_pGDMutableGrid)) + 1), map.gdObject.height), ((((2 * self.rows_pGDMutableGrid) + 2147483648) % 4294967296 - 2147483648)))) + 2147483648) % 4294967296 - 2147483648)
        cursor:setPosition((((x - luau_idiv(cursor.gdObject.width, 2)) + 2147483648) % 4294967296 - 2147483648), (((y - luau_idiv(cursor.gdObject.height, 2)) + 2147483648) % 4294967296 - 2147483648), cursor:getZP())
        cursor:updateGDObject(0)
end

GDMutableGrid.EMPTY = GDMutableGrid.new()

return GDMutableGrid

