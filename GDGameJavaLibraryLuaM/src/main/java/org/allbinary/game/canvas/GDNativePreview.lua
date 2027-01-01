-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDNativePreview = {}
package.loaded["org.allbinary.game.canvas.GDNativePreview"] = GDNativePreview

local Output = {}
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
local FileOutputStream = java_lazy("java.io.FileOutputStream")
-- local IOException = require("java.io.IOException")
local InputStream = java_lazy("java.io.InputStream")
-- local HttpURLConnection = require("java.net.HttpURLConnection")
-- local URL = require("java.net.URL")
-- local URLEncoder = require("java.net.URLEncoder")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local GDPreview = require("org.allbinary.game.canvas.GDPreview")
local Runnable = require("java.lang.Runnable")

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

local function java_sleep(milliseconds)
    local finish = os.clock() + milliseconds / 1000
    while os.clock() < finish do end
end

-- class table GDNativePreview is declared before the requires
GDNativePreview.__index = GDNativePreview
GDNativePreview.className = "GDNativePreview"
GDNativePreview.javaClassName = "org.allbinary.game.canvas.GDNativePreview"
setmetatable(GDNativePreview, {__index = GDPreview})
GDNativePreview.java_implements = " Runnable "
GDNativePreview.java_interfaces = function() return {Runnable} end
-- A process waits when nobody reads what it prints. 
    -- class table Output is declared before the requires
    Output.__index = Output
    Output.className = "Output"
    Output.javaClassName = "org.allbinary.game.canvas.GDNativePreview$Output"
    Output.java_implements = " Runnable "
    Output.java_interfaces = function() return {Runnable} end
    GDNativePreview.Output = Output

    function Output:_init_fields()
        if self.input_pOutput == nil then self.input_pOutput = nil end
    end
    

    function Output._jinit(self, input)
        Output._init_fields(self)
            self.input_pOutput = input
        return self
    end

    function Output.new(...)
        local self = setmetatable({}, Output)
        Output._jinit(self, ...)
        return self
    end
    

    function Output:run()
            local bytes = java_typed_array("B", java_new_array(0, 4096))
            local try_ok, try_error, try_value = pcall(function()
                while self.input_pOutput:read(bytes) >= 0 do
                end
            end)
            if not try_ok then
                try_error = require("allbinary_java").throwable(try_error)
                if require("allbinary_java").catches(try_error, "IOException") then
                    try_ok = true
                    local closed = try_error
                end
            end
            if not try_ok then error(try_error, 0) end
    end


function GDNativePreview:_init_fields()
    self.logUtil_pGDNativePreview = LogUtil.getInstance()
    self.lockObject_pGDNativePreview = {}
    if self.home_pGDNativePreview == nil then self.home_pGDNativePreview = nil end
    if self.address_pGDNativePreview == nil then self.address_pGDNativePreview = nil end
    if self.project_pGDNativePreview == nil then self.project_pGDNativePreview = nil end
    if self.edited_pGDNativePreview == nil then self.edited_pGDNativePreview = nil end
    if self.shownEdited_pGDNativePreview == nil then self.shownEdited_pGDNativePreview = nil end
    if self.isShown_pGDNativePreview == nil then self.isShown_pGDNativePreview = false end
    if self.lastShow_pGDNativePreview == nil then self.lastShow_pGDNativePreview = 0 end
    if self.isRunning_f_pGDNativePreview == nil then self.isRunning_f_pGDNativePreview = false end
    if self.process_pGDNativePreview == nil then self.process_pGDNativePreview = nil end
    self.lastProject_pGDNativePreview = ""
end


function GDNativePreview.installConfigured()
        local home = require("java.lang.System").getProperty("allbinary.gd.preview", "")
        if rawequal(home:length(), 0) or not (GDNativePreview.library(File.new(home)):isFile()) then
            return
        end
        GDPreview.install(GDNativePreview.new(File.new(home), require("allbinary_java").number_value(require("java.lang.Integer").getInteger("allbinary.gd.preview.port", 8097), "intValue")))
        GDPreview.getInstance():load("")
end


function GDNativePreview._jinit(self, home, port)
    java_super_init(GDPreview, self)
    GDNativePreview._init_fields(self)
        self.home_pGDNativePreview = home:getAbsoluteFile()
        self.address_pGDNativePreview = "http://127.0.0.1:" .. require("allbinary_java").to_string(port) .. "/"
    return self
end

function GDNativePreview.new(...)
    local self = setmetatable({}, GDNativePreview)
    GDNativePreview._jinit(self, ...)
    return self
end


function GDNativePreview.library(home)
        return File.new(File.new(home, "lib"), "preview.jar")
end


function GDNativePreview:load(path)
        do -- synchronized
            if (self.lockObject_pGDNativePreview) == nil then error(require("java.lang.NullPointerException").new(), 0) end
            self.project_pGDNativePreview = path
            self.edited_pGDNativePreview = nil
            self.shownEdited_pGDNativePreview = nil
            self:start()
        end
end
java_overload(GDNativePreview, "load", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


function GDNativePreview:show_j0()
        do -- synchronized
            if (self.lockObject_pGDNativePreview) == nil then error(require("java.lang.NullPointerException").new(), 0) end
            if self:isHeld() then
                return
            end
            self.isShown_pGDNativePreview = true
            self:start()
        end
end


function GDNativePreview:show_j2(path, text)
        do -- synchronized
            if (self.lockObject_pGDNativePreview) == nil then error(require("java.lang.NullPointerException").new(), 0) end
            if self:isHeld() then
                return
            end
            local isSame = (function() if rawequal(text, nil) then return rawequal(self.shownEdited_pGDNativePreview, nil) else return (text == self.shownEdited_pGDNativePreview) end end)()
            if not (isSame) then
                self.project_pGDNativePreview = path
                self.edited_pGDNativePreview = text
                self.shownEdited_pGDNativePreview = text
            end
            self.isShown_pGDNativePreview = true
            self:start()
        end
end
function GDNativePreview:show(...)
    local count = select("#", ...)
    if count == 0 then return self:show_j0(...) end
    if count == 2 then return self:show_j2(...) end
    local parent = getmetatable(GDNativePreview).__index
    if parent.show then return parent.show(self, ...) end
    error("No method show takes " .. count .. " arguments")
end
GDNativePreview.show__jdispatcher = GDNativePreview.show


function GDNativePreview:isHeld()
        local time = require("java.lang.System").currentTimeMillis()
        local isHeld = time - self.lastShow_pGDNativePreview < GDNativePreview.HELD_MILLIS
        self.lastShow_pGDNativePreview = time
        return isHeld
end
java_overload(GDNativePreview, "isHeld", 0, nil, "")


function GDNativePreview:start()
        if not (self.isRunning_f_pGDNativePreview) then
            self.isRunning_f_pGDNativePreview = true
            local thread = require("java.lang.Thread").new(self, "GDPreview")
            thread:setDaemon(true)
            thread:start()
        end
end
java_overload(GDNativePreview, "start", 0, nil, "")


function GDNativePreview:run()
        while true do
            local nextProject = nil
            local nextEdited = nil
            local isNextShown = false
            do -- synchronized
                if (self.lockObject_pGDNativePreview) == nil then error(require("java.lang.NullPointerException").new(), 0) end
                nextProject = self.project_pGDNativePreview
                nextEdited = self.edited_pGDNativePreview
                isNextShown = self.isShown_pGDNativePreview
                self.project_pGDNativePreview = nil
                self.edited_pGDNativePreview = nil
                self.isShown_pGDNativePreview = false
                if rawequal(nextProject, nil) and not (isNextShown) then
                    self.isRunning_f_pGDNativePreview = false
                    return
                end
            end
            local try_ok, try_error, try_value = pcall(function()
                local isNew = self:connect()
                local path = (function() if rawequal(nextProject, nil) and isNew then return self.lastProject_pGDNativePreview else return nextProject end end)()
                if not rawequal(path, nil) and #path > 0 then
                    self.lastProject_pGDNativePreview = path
                    local file = File.new(path)
                    local command = require("allbinary_java").to_string(GDNativePreview.LOAD) .. require("allbinary_java").to_string(URLEncoder.encode(file:getAbsoluteFile():getParent(), GDNativePreview.ENCODING))
                    if not rawequal(nextEdited, nil) then
                        command = require("allbinary_java").to_string(command) .. require("allbinary_java").to_string(GDNativePreview.EDITED) .. require("allbinary_java").to_string(URLEncoder.encode(self:write(nextEdited):getPath(), GDNativePreview.ENCODING))
                    end
                    self:request(command)
                end
                if isNextShown and not ((self:request(GDNativePreview.SHOW) == GDNativePreview.OPEN)) then
                    self:open()
                end
            end)
            if not try_ok then
                try_error = require("allbinary_java").throwable(try_error)
                if require("allbinary_java").catches(try_error, "Exception") then
                    try_ok = true
                    local e = try_error
                self.logUtil_pGDNativePreview:put("The preview server did not answer", self, "run", e)
                end
            end
            if not try_ok then error(try_error, 0) end
        end
end
java_overload(GDNativePreview, "run", 0, nil, "")


-- throws IOException
function GDNativePreview:write(text)
        local folder = File.new(File.new(self.home_pGDNativePreview, "work"), "edited")
        folder:mkdirs()
        local file = File.new(folder, "game.json")
        local output = FileOutputStream.new(file)
        local try_ok, try_error, try_value = pcall(function()
            output:write({string.byte(text, 1, -1)})
        end)
        do -- finally
            output:close()
        end
        if not try_ok then error(try_error, 0) end
        return file
end
java_overload(GDNativePreview, "write", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


-- throws Exception
function GDNativePreview:connect()
        if self:isAnswering() then
            if ((string.find(self:request(GDNativePreview.STATUS), GDNativePreview.PROTOCOL, 1, true) or 0) - 1) >= 0 then
                return false
            end
            self:request(GDNativePreview.STOP)
            do
                local index = 0
                while index < GDNativePreview.TRIES and self:isAnswering() do
                require("java.lang.Thread").sleep(GDNativePreview.TRY_MILLIS)
                index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        local java = require("java.lang.System").getProperty("allbinary.gd.preview.java", File.new(File.new(require("java.lang.System").getProperty("java.home"), "bin"), "java"):getPath())
        local builder = ProcessBuilder.new({java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" .. require("allbinary_java").to_string(File.new(self.home_pGDNativePreview, "work"):getPath()), "-jar", GDNativePreview.library(self.home_pGDNativePreview):getPath(), require("allbinary_java").to_string(URL.new(self.address_pGDNativePreview):getPort()) .. "", self.home_pGDNativePreview:getPath()})
        builder:directory(File.new(File.new(self.home_pGDNativePreview, "templates"), "GDToolJavaLibraryM"))
        builder:redirectErrorStream(true)
        self.process_pGDNativePreview = builder:start()
        local output = require("java.lang.Thread").new(Output.new(self.process_pGDNativePreview:getInputStream()), "GDPreviewOutput")
        output:setDaemon(true)
        output:start()
        for index = 0, GDNativePreview.TRIES - 1 do
            require("java.lang.Thread").sleep(GDNativePreview.TRY_MILLIS)
            if self:isAnswering() then
                return true
            end
        end
        self.process_pGDNativePreview:destroy()
        error(java_exception("IOException", self.address_pGDNativePreview), 0)
end
java_overload(GDNativePreview, "connect", 0, nil, "")


function GDNativePreview:isAnswering()
        local try_ok, try_error, try_value = pcall(function()
            self:request(GDNativePreview.STATUS)
            do return "__jreturn", true end
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "IOException") then
                try_ok = true
                local notStarted = try_error
            return false
            end
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDNativePreview, "isAnswering", 0, nil, "")


-- throws IOException
function GDNativePreview:request(command)
        local connection = URL.new(require("allbinary_java").to_string(self.address_pGDNativePreview) .. "preview/" .. require("allbinary_java").to_string(command)):openConnection()
        connection:setConnectTimeout(GDNativePreview.CONNECT_MILLIS)
        connection:setReadTimeout(GDNativePreview.READ_MILLIS)
        local try_ok, try_error, try_value = pcall(function()
            if not rawequal(connection:getResponseCode(), HttpURLConnection.HTTP_OK) then
                error(java_exception("IOException", require("allbinary_java").to_string(command) .. " " .. require("allbinary_java").to_string(connection:getResponseCode())), 0)
            end
            local answer = require("java.lang.StringBuilder").new()
            local input = connection:getInputStream()
            local try_ok, try_error, try_value = pcall(function()
                local next = input:read()
                while not rawequal(next, -(1)) do
                    answer:append(require("allbinary_java").to_char(next))
                    next = input:read()
                end
            end)
            do -- finally
                input:close()
            end
            if not try_ok then error(try_error, 0) end
            do return "__jreturn", require("allbinary_java").to_string(answer) end
        end)
        do -- finally
            connection:disconnect()
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDNativePreview, "request", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


-- throws IOException
function GDNativePreview:open()
        if (("true") == require("java.lang.System").getProperty("allbinary.test.blockExternalLaunch")) then
            self.logUtil_pGDNativePreview:putF("Blocked " .. require("allbinary_java").to_string(self.address_pGDNativePreview), self, "open")
            return
        end
        local system = require("java.lang.System").getProperty("os.name", ""):toLowerCase()
        local command = nil
        if (string.sub(system, 1, #"windows") == "windows") then
            command = {"rundll32", "url.dll,FileProtocolHandler", self.address_pGDNativePreview}
        elseif (string.sub(system, 1, #"mac") == "mac") then
            command = {"open", self.address_pGDNativePreview}
        else
            command = {"xdg-open", self.address_pGDNativePreview}
        end
        ProcessBuilder.new(command):start()
end
java_overload(GDNativePreview, "open", 0, nil, "")

GDNativePreview.LOAD = "load?project="
GDNativePreview.EDITED = "&game="
GDNativePreview.STOP = "stop"
GDNativePreview.PROTOCOL = "\"protocol\":3"
GDNativePreview.ENCODING = "UTF-8"
GDNativePreview.STATUS = "status"
GDNativePreview.SHOW = "show"
GDNativePreview.OPEN = "open"
GDNativePreview.HELD_MILLIS = 500
GDNativePreview.TRIES = 100
GDNativePreview.TRY_MILLIS = 200
GDNativePreview.CONNECT_MILLIS = 1000
GDNativePreview.READ_MILLIS = 5000

return GDNativePreview

