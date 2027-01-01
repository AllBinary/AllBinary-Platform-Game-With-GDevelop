-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDNativeDirectories = {}
package.loaded["org.allbinary.game.canvas.GDNativeDirectories"] = GDNativeDirectories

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

local File = java_lazy("java.io.File")
-- local IOException = require("java.io.IOException")
local AbFileSystem = java_lazy("org.allbinary.logic.io.file.AbFileSystem")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local GDDirectories = require("org.allbinary.game.canvas.GDDirectories")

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

-- Native host opt-in. Only single folder names under existing, trusted roots are writable. 
-- class table GDNativeDirectories is declared before the requires
GDNativeDirectories.__index = GDNativeDirectories
GDNativeDirectories.className = "GDNativeDirectories"
GDNativeDirectories.javaClassName = "org.allbinary.game.canvas.GDNativeDirectories"
setmetatable(GDNativeDirectories, {__index = GDDirectories})

function GDNativeDirectories:_init_fields()
    if self.desktop_pGDNativeDirectories == nil then self.desktop_pGDNativeDirectories = nil end
    if self.documents_pGDNativeDirectories == nil then self.documents_pGDNativeDirectories = nil end
end


function GDNativeDirectories.installConfigured()
        local root = require("java.lang.System").getProperty("allbinary.gd.directoryRoot", "")
        if (#root == 0) then
            return
        end
        local try_ok, try_error, try_value = pcall(function()
            GDDirectories.install(GDNativeDirectories.new(File.new(root)))
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "IOException", "SecurityException") then
                try_ok = true
                local invalidRoot = try_error
            GDDirectories.install(GDDirectories.new())
            end
        end
        if not try_ok then error(try_error, 0) end
end


function GDNativeDirectories._jinit(self, root)
    java_super_init(GDDirectories, self)
    GDNativeDirectories._init_fields(self)
        local approved = GDNativeDirectories.existing(root)
        self.desktop_pGDNativeDirectories = GDNativeDirectories.existing(File.new(approved, "Desktop"))
        self.documents_pGDNativeDirectories = GDNativeDirectories.existing(File.new(approved, "Documents"))
    return self
end

function GDNativeDirectories.new(...)
    local self = setmetatable({}, GDNativeDirectories)
    GDNativeDirectories._jinit(self, ...)
    return self
end


-- throws IOException
function GDNativeDirectories.existing(directory)
        if not (directory:isAbsolute()) or rawequal(directory:getParentFile(), nil) or not (AbFileSystem.getInstance():isDirectory(directory:getPath())) or not (require("allbinary_java").equals(directory, directory:getCanonicalFile())) then
            error(java_exception("IOException", "Expected an existing, canonical directory"), 0)
        end
        return directory
end


function GDNativeDirectories:desktopPath()
        return self.desktop_pGDNativeDirectories:getPath()
end
java_overload(GDNativeDirectories, "desktopPath", 0, nil, "")


function GDNativeDirectories:documentsPath()
        return self.documents_pGDNativeDirectories:getPath()
end
java_overload(GDNativeDirectories, "documentsPath", 0, nil, "")


function GDNativeDirectories.validLeaf(name)
        if (#name == 0) or #name > 255 or not ((name == string.match(name, "^%s*(.-)%s*$"))) or ("." == "" or string.sub(name, -#".") == ".") then
            return false
        end
        for index = 0, #name - 1 do
            local c = string.sub(name, (index) + 1, (index) + 1)
            if not (require("java.lang.Character").isLetterOrDigit(c)) and not rawequal(c, " ") and not rawequal(c, "_") and not rawequal(c, "-") and not rawequal(c, ".") then
                return false
            end
        end
        local dot = ((string.find(name, ".", 1, true) or 0) - 1)
        local base = ((function() if dot < 0 then return name else return string.sub(name, (0) + 1, dot) end end)()):trim()
        if (#base == 0) or (string.lower(base) == string.lower("con")) or (string.lower(base) == string.lower("prn")) or (string.lower(base) == string.lower("aux")) or (string.lower(base) == string.lower("nul")) then
            return false
        end
        return not rawequal(#base, 4) or not ((string.match(string.sub(base, (3) + 1, (3) + 1), "^%d$") ~= nil)) or (not (base:regionMatches(true, 0, "com", 0, 3)) and not (base:regionMatches(true, 0, "lpt", 0, 3)))
end


function GDNativeDirectories:makeDirectory(path)
        local try_ok, try_error, try_value = pcall(function()
            local parent = nil
            if (string.sub(path, 1, #require("allbinary_java").to_string(self:desktopPath()) .. require("allbinary_java").to_string(FileSystem.PathDelimiter())) == require("allbinary_java").to_string(self:desktopPath()) .. require("allbinary_java").to_string(FileSystem.PathDelimiter())) then
                parent = self.desktop_pGDNativeDirectories
            elseif (string.sub(path, 1, #require("allbinary_java").to_string(self:documentsPath()) .. require("allbinary_java").to_string(FileSystem.PathDelimiter())) == require("allbinary_java").to_string(self:documentsPath()) .. require("allbinary_java").to_string(FileSystem.PathDelimiter())) then
                parent = self.documents_pGDNativeDirectories
            else
                do return "__jreturn", false end
            end
            local leaf = string.sub(path, ((((parent:getPath():length() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
            if not (GDNativeDirectories.validLeaf(leaf)) then
                do return "__jreturn", false end
            end
            local child = File.new(GDNativeDirectories.existing(parent), leaf)
            if not (require("allbinary_java").equals(child, child:getCanonicalFile())) or AbFileSystem.getInstance():isDirectoryOrFile(child:getPath()) then
                do return "__jreturn", false end
            end
            do return "__jreturn", child:mkdir() end
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "IOException", "SecurityException") then
                try_ok = true
                local invalidDirectory = try_error
            return false
            end
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDNativeDirectories, "makeDirectory", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")

return GDNativeDirectories

