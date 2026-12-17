--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.configuration.persistance

local JSONPersistance = {}
package.loaded["org.allbinary.game.configuration.persistance.JSONPersistance"] = JSONPersistance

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

local ByteArrayInputStream = java_lazy("java.io.ByteArrayInputStream")
local ByteArrayOutputStream = java_lazy("java.io.ByteArrayOutputStream")
local DataInputStream = java_lazy("java.io.DataInputStream")
local DataOutputStream = java_lazy("java.io.DataOutputStream")
local RecordEnumeration = java_lazy("javax.microedition.rms.RecordEnumeration")
local RecordStore = java_lazy("javax.microedition.rms.RecordStore")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local BasicPersitance = require("org.allbinary.game.configuration.persistance.BasicPersitance")
local NullRecordComparator = java_lazy("org.allbinary.game.configuration.persistance.NullRecordComparator")
local NullRecordFilter = java_lazy("org.allbinary.game.configuration.persistance.NullRecordFilter")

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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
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

-- class table JSONPersistance is declared before the requires
JSONPersistance.__index = JSONPersistance
JSONPersistance.className = "JSONPersistance"
JSONPersistance.javaClassName = "org.allbinary.game.configuration.persistance.JSONPersistance"
setmetatable(JSONPersistance, {__index = BasicPersitance})

function JSONPersistance:_init_fields()
    self.tsUtil_pJSONPersistance = TsUtil.getInstance()
end


function JSONPersistance._jinit(self, recordId)
    java_super_init(BasicPersitance, self, recordId)
    JSONPersistance._init_fields(self)
        -- super(...) made self above
    return self
end

function JSONPersistance.new(...)
    local self = setmetatable({}, JSONPersistance)
    JSONPersistance._jinit(self, ...)
    return self
end


-- throws Exception
function JSONPersistance:loadAll_j1(abeClientInformation)
        self:loadAll(abeClientInformation, 1)
end


-- throws Exception
function JSONPersistance:loadAll_j2(abeClientInformation, size)
        local recordStore = RecordStore.openRecordStore(self:getRecordId(abeClientInformation), true)
        local recordEnum = recordStore:enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
        self.logUtil:putF(tostring(StringMaker.new():append(self.persistanceStrings.NUMBER_OF_RECORDS):appendint(java_int(recordEnum:numRecords()))), self, self.persistanceStrings.LOAD_ALL)
        local smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        local stringBuffer = StringMaker.new()
        local byteArrayInputStream = nil
        local inputStream = nil
        local value = nil
        local id = 0
        while recordEnum:hasNextElement() do
            id = recordEnum:nextRecordId()
            stringBuffer:delete(0, stringBuffer:length())
            self.logUtil:putF(tostring(stringBuffer:append(JSONPersistance.JSON_):append(self.persistanceStrings.LOADING_ID):appendint(id)), self, self.persistanceStrings.LOAD_ALL)
            byteArrayInputStream = ByteArrayInputStream.new(self.tsUtil_pJSONPersistance:getRecord(recordStore, id))
            inputStream = DataInputStream.new(byteArrayInputStream)
            for index = 0, size - 1 do
                value = inputStream:readUTF()
                self.logUtil:putF(value, self, self.persistanceStrings.LOAD_ALL)
                self.valueList:add(value)
            end
            self.idList:add(smallIntegerSingletonFactory:getAt(id))
        end
        recordStore:closeRecordStore()
end
function JSONPersistance:loadAll(...)
    local count = select("#", ...)
    if count == 1 then return self:loadAll_j1(...) end
    if count == 2 then return self:loadAll_j2(...) end
    local parent = getmetatable(JSONPersistance).__index
    if parent.loadAll then return parent.loadAll(self, ...) end
    error("No method loadAll takes " .. count .. " arguments")
end
JSONPersistance.loadAll__jdispatcher = JSONPersistance.loadAll


-- throws Exception
function JSONPersistance:save(abeClientInformation, stringAsJSON)
        self.logUtil:putF(tostring(StringMaker.new():append(JSONPersistance.JSON_):append(self.persistanceStrings.SAVING):append(stringAsJSON)), self, self.commonStrings.SAVE)
        local recordStore = RecordStore.openRecordStore(self:getRecordId(abeClientInformation), true)
        local byteArrayOutputStream = require("java.io.ByteArrayOutputStream").new()
        local outputStream = DataOutputStream.new(byteArrayOutputStream)
        outputStream:writeUTF(stringAsJSON)
        local savedGameBytes = byteArrayOutputStream:toByteArray()
        recordStore:addRecord(savedGameBytes, 0, (savedGameBytes.n or #savedGameBytes))
        recordStore:closeRecordStore()
end
java_overload(JSONPersistance, "save", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "AbeClientInformationInterface")) and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:AbeClientInformationInterface,ClassOrInterfaceType:String")


function JSONPersistance:getJSONAsString()
        if self.valueList:size() > 0 then
            return self.valueList:get(0)
        end
        return StringUtil.getInstance().EMPTY_STRING
end
java_overload(JSONPersistance, "getJSONAsString", 0, nil, "")

JSONPersistance.JSON_ = "JSON "

return JSONPersistance

