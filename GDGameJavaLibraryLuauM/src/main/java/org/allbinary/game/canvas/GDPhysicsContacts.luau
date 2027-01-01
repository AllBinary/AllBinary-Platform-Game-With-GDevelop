--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsContacts = {}
JR.loaded["org.allbinary.game.canvas.GDPhysicsContacts"] = GDPhysicsContacts

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Boolean = JR.java_lazy("java.lang.Boolean")
local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local Body = java_lazy("org.jbox2d.dynamics.Body")
local ContactEdge = java_lazy("org.jbox2d.dynamics.contacts.ContactEdge")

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

-- Preserve contacts that begin and end between two GDevelop event passes. 
-- class table GDPhysicsContacts is declared before the requires
GDPhysicsContacts.__index = GDPhysicsContacts
GDPhysicsContacts.className = "GDPhysicsContacts"
GDPhysicsContacts.javaClassName = "org.allbinary.game.canvas.GDPhysicsContacts"

function GDPhysicsContacts:_init_fields()
    self.previous_pGDPhysicsContacts = IdentityHashMap.new()
    self.current_pGDPhysicsContacts = IdentityHashMap.new()
end

function GDPhysicsContacts._jinit(self)
    GDPhysicsContacts._init_fields(self)
    return self
end

function GDPhysicsContacts.new()
    return GDPhysicsContacts._jinit(setmetatable({}, GDPhysicsContacts))
end


function GDPhysicsContacts:begin(body)
        self.previous_pGDPhysicsContacts:clear()
        do
            local edge = body:getContactList()
            while edge ~= nil do
            if edge.contact:isTouching() then
                self.previous_pGDPhysicsContacts:put(edge.other, true)
            end
            edge = edge.next_f
            end
        end
        self.current_pGDPhysicsContacts:clear()
end


function GDPhysicsContacts:sample(body)
        do
            local edge = body:getContactList()
            while edge ~= nil do
            if edge.contact:isTouching() then
                self.current_pGDPhysicsContacts:put(edge.other, true)
            end
            edge = edge.next_f
            end
        end
end


function GDPhysicsContacts:touching(other, started)
        return self.current_pGDPhysicsContacts:containsKey(other) and (not (started) or not (self.previous_pGDPhysicsContacts:containsKey(other)))
end

return GDPhysicsContacts

