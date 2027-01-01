-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.game.canvas

local GDGlobals = {}
package.loaded["org.allbinary.game.canvas.GDGlobals"] = GDGlobals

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

local HashMap = java_lazy("java.util.HashMap")
local HashSet = java_lazy("java.util.HashSet")
local Control = java_lazy("javax.microedition.media.Control")
local RateControl = java_lazy("javax.microedition.media.control.RateControl")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local Player = java_lazy("javax.microedition.media.Player")
local CompositeSound = java_lazy("org.allbinary.media.audio.CompositeSound")
local NoPlayer = java_lazy("org.allbinary.media.audio.NoPlayer")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local PlayerComposite = java_lazy("org.allbinary.media.audio.PlayerComposite")
local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local GDExtensionSound = java_lazy("org.allbinary.game.canvas.GDExtensionSound")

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

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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

-- class table GDGlobals is declared before the requires
GDGlobals.__index = GDGlobals
GDGlobals.className = "GDGlobals"
GDGlobals.javaClassName = "org.allbinary.game.canvas.GDGlobals"
-- Sound and music channels have separate identifiers and persist across scenes.
    local Channel = {}
    Channel.__index = Channel
    Channel.className = "Channel"
    Channel.javaClassName = "org.allbinary.game.canvas.GDGlobals$Channel"
    GDGlobals.Channel = Channel

    function Channel:_init_fields()
        if self.player == nil then self.player = nil end
        if self.volume == nil then self.volume = 0 end
        if self.volumeFraction == nil then self.volumeFraction = 0.0 end
        if self.paused == nil then self.paused = false end
        if self.spatial == nil then self.spatial = false end
        if self.x == nil then self.x = 0.0 end
        if self.y == nil then self.y = 0.0 end
        if self.z == nil then self.z = 0.0 end
    end
    

    function Channel:setVolume(volume)
            self.volume = volume
            if not (self.spatial) then
                self.__javaOuter:setPlaybackVolume(self.player, volume)
                return
            end
            local dx = (self.x - self.__javaOuter.listenerX_pGDGlobals + 0.0)
            local dy = (self.y - self.__javaOuter.listenerY_pGDGlobals + 0.0)
            local dz = (self.z - self.__javaOuter.listenerZ_pGDGlobals + 0.0)
            local distance = math.sqrt(dx * dx + dy * dy + dz * dz)
            local horizontal = (require("java.lang.Math").hypot(dx, dz) + 0.0)
            local pan = (function() if rawequal(horizontal, 0.0) then return 0 else return dx / horizontal end end)()
            local level = (volume * self.__javaOuter.masterVolume_f_pGDGlobals * self.__javaOuter.soundShare_pGDGlobals / (10000.0 * java_fmax(1, distance)) + 0.0)
            local angle = (java_div((pan + 1.0) * require("java.lang.Math").PI, 4) + 0.0)
            self.player:setVolume((((java_round_l(level * math.cos(angle))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(level * math.sin(angle))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    end
    

    function Channel._jinit(self, player, volume)
        Channel._init_fields(self)
            self.player = player
            self.volume = volume
        return self
    end

    function Channel.new(...)
        local self = setmetatable({}, Channel)
        Channel._jinit(self, ...)
        return self
    end
        function Channel.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, Channel)
            Channel._jinit(self, ...)
            return self
        end


function GDGlobals:_init_fields()
    self.extensionNodes_pGDGlobals = HashMap.new()
    self.implicitStructureStrings = HashMap.new()
    if self.selectedLeaderboardIndex == nil then self.selectedLeaderboardIndex = 0 end
    self.highScoresTitle = ""
    self.highScoresNameArray = java_new_array(nil, 0)
    self.highScoresLongArray = java_typed_array("J", java_new_array(0, 0))
    self.masterVolume_f_pGDGlobals = 100.0
    if self.listenerX_pGDGlobals == nil then self.listenerX_pGDGlobals = 0.0 end
    if self.listenerY_pGDGlobals == nil then self.listenerY_pGDGlobals = 0.0 end
    if self.listenerZ_pGDGlobals == nil then self.listenerZ_pGDGlobals = 0.0 end
    self.pendingSoundPositions_pGDGlobals = HashMap.new()
    self.songShare_pGDGlobals = 100
    self.soundShare_pGDGlobals = 100
    self.songVolumes_pGDGlobals = HashMap.new()
    self.soundChannels = HashMap.new()
    self.musicChannels = HashMap.new()
    self.loadedSounds_pGDGlobals = HashSet.new()
    self.extensionSounds_pGDGlobals = HashMap.new()
    self.extraChannels_pGDGlobals = HashMap.new()
    self.nullUtil = NullUtil.getInstance()
    self.arrayUtil = ArrayUtil.getInstance()
    self.groupFactory = GroupFactory.getInstance()
    self.commonStrings = CommonStrings.getInstance()
end

function GDGlobals._jinit(self)
    GDGlobals._init_fields(self)
    return self
end

function GDGlobals.new()
    return GDGlobals._jinit(setmetatable({}, GDGlobals))
end


function GDGlobals:registerExtensionNode(name, node)
        if not rawequal(node, nil) then
            self.extensionNodes_pGDGlobals:put(name, node)
        end
end


-- throws Exception
function GDGlobals:extensionNode(name, registry)
        if self.extensionNodes_pGDGlobals:containsKey(name) then
            return self.extensionNodes_pGDGlobals:get(name)
        end
        return require("allbinary_java").get_class(registry):getField(name):get(registry)
end


function GDGlobals:positionSound(index, x, y, z)
        x = x + 0.0
        y = y + 0.0
        z = z + 0.0
        local sound = self.soundChannels:get(index)
        if rawequal(sound, nil) then
            self.pendingSoundPositions_pGDGlobals:put(index, {jt = "D", x, y, z})
            return
        end
        sound.spatial = true
        sound.x = x
        sound.y = y
        sound.z = z
        sound:setVolume(sound.volume)
end


function GDGlobals:moveListener(x, y, z)
        x = x + 0.0
        y = y + 0.0
        z = z + 0.0
        if rawequal(self.listenerX_pGDGlobals, x) and rawequal(self.listenerY_pGDGlobals, y) and rawequal(self.listenerZ_pGDGlobals, z) then
            return
        end
        self.listenerX_pGDGlobals = x
        self.listenerY_pGDGlobals = y
        self.listenerZ_pGDGlobals = z
        for java_i_N68821, sound in require("allbinary_java").each(self.soundChannels:values()) do
            if sound.spatial then
                sound:setVolume(sound.volume)
            end
        end
end


function GDGlobals:masterVolume()
        return self.masterVolume_f_pGDGlobals
end


function GDGlobals:setPlaybackVolume(player, requested)
        local share = (function() if self.songVolumes_pGDGlobals:containsKey(player) then return self.songShare_pGDGlobals else return self.soundShare_pGDGlobals end end)()
        local level = (((java_round_l((requested + 0.0) * self.masterVolume_f_pGDGlobals / 100.0 * (share + 0.0) / 100.0)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        player:setVolume(level, level)
end


function GDGlobals:setSongVolume(player, requested)
        self.songVolumes_pGDGlobals:put(player, requested)
        self:setPlaybackVolume(player, requested)
end


function GDGlobals:songLevel(requested)
        return java_idiv((((requested * self.songShare_pGDGlobals) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 100)
end


function GDGlobals:setVolumeShares(songShare, soundShare)
        if rawequal(self.songShare_pGDGlobals, songShare) and rawequal(self.soundShare_pGDGlobals, soundShare) then
            return
        end
        self.songShare_pGDGlobals = songShare
        self.soundShare_pGDGlobals = soundShare
        for java_i_N69898, player in require("allbinary_java").each(self.songVolumes_pGDGlobals:keySet()) do
            self:setPlaybackVolume(player, self.songVolumes_pGDGlobals:get(player))
        end
        for java_i_N70014, channel in require("allbinary_java").each(self.soundChannels:values()) do
            channel:setVolume(channel.volume)
        end
        for java_i_N70113, channel in require("allbinary_java").each(self.musicChannels:values()) do
            channel:setVolume(channel.volume)
        end
end


function GDGlobals:setMasterVolume(value)
        value = value + 0.0
        self.masterVolume_f_pGDGlobals = java_fmax(0, java_fmin(100, value))
        for java_i_N70354, channel in require("allbinary_java").each(self.soundChannels:values()) do
            channel:setVolume(channel.volume)
        end
        for java_i_N70453, channel in require("allbinary_java").each(self.musicChannels:values()) do
            channel:setVolume(channel.volume)
        end
end


-- throws Exception
function GDGlobals:playExtensionSound_j1(name)
        self:playExtensionSound(name, 100)
end


-- throws Exception
function GDGlobals:playExtensionSound_j2(name, volume)
        if not ((".wav" == "" or string.sub(name, -#".wav") == ".wav")) or (string.find(name, "/", 1, true) ~= nil) or (string.find(name, "\\", 1, true) ~= nil) or (string.find(name, "..", 1, true) ~= nil) then
            error(require("java.lang.IllegalArgumentException").new("Expected a packaged WAV resource"), 0)
        end
        if not (self.extensionSounds_pGDGlobals:containsKey(name)) then
            self.extensionSounds_pGDGlobals:put(name, GDExtensionSound.new(name))
        end
        local player = self:prepareAudio(self.extensionSounds_pGDGlobals:get(name))
        self:setPlaybackVolume(player, volume)
        player:start()
end
function GDGlobals:playExtensionSound(...)
    local count = select("#", ...)
    if count == 1 then return self:playExtensionSound_j1(...) end
    if count == 2 then return self:playExtensionSound_j2(...) end
    error("No method playExtensionSound takes " .. count .. " arguments")
end
GDGlobals.playExtensionSound__jdispatcher = GDGlobals.playExtensionSound


-- throws Exception
function GDGlobals:prepareAudio(sound)
        self.loadedSounds_pGDGlobals:add(sound)
        if rawequal(sound:getPlayerP(), NoPlayer.NO_PLAYER) then
            sound:init()
        end
        return sound:getPlayerP()
end


-- throws Exception
function GDGlobals:includeLoadedAudio(sounds)
        do
            local i = 0
            while i < sounds:size() do
            self.loadedSounds_pGDGlobals:add(sounds:get(i))
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end


-- throws Exception
function GDGlobals:unloadAllAudio(channels)
        for java_i_N71878, sound in require("allbinary_java").each(HashSet.new(self.loadedSounds_pGDGlobals)) do
            self:unloadAudio(sound)
        end
        self.musicChannels:clear()
        self.pendingSoundPositions_pGDGlobals:clear()
        self.soundChannels:clear()
        self.extraChannels_pGDGlobals:clear()
        for java_i_N72074, list in require("allbinary_java").each(channels) do
            if not rawequal(list, nil) then
                list:clear()
            end
        end
end


function GDGlobals.removeChannels(channels, player)
        local matching = HashSet.new()
        for java_i_N72310, index in require("allbinary_java").each(channels:keySet()) do
            if rawequal(channels:get(index).player, player) then
                matching:add(index)
            end
        end
        for java_i_N72457, index in require("allbinary_java").each(matching) do
            channels:remove(index)
        end
end


-- throws Exception
function GDGlobals:unloadAudio(sound)
        self.loadedSounds_pGDGlobals:remove(sound)
        if rawequal(sound:getPlayerP(), NoPlayer.NO_PLAYER) then
            return
        end
        local player = sound:getPlayerP()
        GDGlobals.removeChannels(self.soundChannels, player)
        GDGlobals.removeChannels(self.musicChannels, player)
        self.songVolumes_pGDGlobals:remove(player)
        player:stop()
        player:deallocate()
        player:close()
        sound:setPlayerP(NoPlayer.NO_PLAYER)
end


function GDGlobals:musicPaused(index)
        local music = self.musicChannels:get(index)
        return not rawequal(music, nil) and music.paused
end


function GDGlobals:musicPlaying(index)
        local music = self.musicChannels:get(index)
        return not rawequal(music, nil) and not (music.paused) and rawequal(music.player:getState(), Player.STARTED)
end


function GDGlobals:soundPaused(index)
        local channel = self.soundChannels:get(index)
        return not rawequal(channel, nil) and channel.paused
end


function GDGlobals:soundStopped(index)
        local channel = self.soundChannels:get(index)
        if rawequal(channel, nil) then
            return true
        end
        if channel.paused then
            return false
        end
        local state = channel.player:getState()
        return rawequal(state, Player.PREFETCHED) or rawequal(state, Player.CLOSED)
end


function GDGlobals:channelIndex(expression, argument)
        local objects = {"", argument}
        expression:processExtensionParams(objects, java_typed_array("I", java_new_array(0, 2)), java_typed_array("J", java_new_array(0, 2)), java_typed_array("F", java_new_array(0.0, 2)))
        return require("allbinary_java").number_value((expression:getReturnValue()), "intValue")
end


function GDGlobals:channelList(channels, index)
        if index >= 0 and index < (channels.n or #channels) then
            return channels[index + 1]
        end
        if index < 0 then
            error(require("java.lang.IllegalArgumentException").new("Negative channel " .. require("allbinary_java").to_string(index)), 0)
        end
        if not (self.extraChannels_pGDGlobals:containsKey(index)) then
            self.extraChannels_pGDGlobals:put(index, BasicArrayListD.new())
        end
        return self.extraChannels_pGDGlobals:get(index)
end


-- throws Exception
function GDGlobals:stopSoundChannel(index)
        local channel = self.soundChannels:remove(index)
        if not rawequal(channel, nil) then
            channel.player:stop()
        end
end


-- throws Exception
function GDGlobals:stopMusicChannel(index)
        local channel = self.musicChannels:remove(index)
        if not rawequal(channel, nil) then
            channel.player:stop()
        end
end


function GDGlobals.pitch(channel)
        if rawequal(channel, nil) then
            return 1.0
        end
        local control = channel.player:getControl("RateControl")
        if java_instanceof(control, RateControl) then
            return ((control):getRate() + 0.0) / 100000.0
        end
        return 1.0
end


function GDGlobals.applyPitch(player, pitch)
        pitch = pitch + 0.0
        local control = player:getControl("RateControl")
        if java_instanceof(control, RateControl) then
            ;(control):setRate((((java_round_l(java_fmax(0.5, java_fmin(4, pitch)) * 100000.0)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
end


function GDGlobals:trackSound(index, player, volume)
        self.soundChannels:put(index, Channel.newEnclosed(self, player, volume))
        local pending = self.pendingSoundPositions_pGDGlobals:remove(index)
        if not rawequal(pending, nil) then
            self:positionSound(index, pending[1], pending[2], pending[3])
        end
end


function GDGlobals:trackMusic(index, player, volume)
        self.songVolumes_pGDGlobals:put(player, volume)
        self.musicChannels:put(index, Channel.newEnclosed(self, player, volume))
end

return GDGlobals

