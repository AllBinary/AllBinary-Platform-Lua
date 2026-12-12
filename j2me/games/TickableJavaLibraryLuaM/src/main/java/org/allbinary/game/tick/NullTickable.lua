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
-- package org.allbinary.game.tick

local NullTickable = {}
package.loaded["org.allbinary.game.tick.NullTickable"] = NullTickable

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

local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local TickableInterface = require("org.allbinary.game.tick.TickableInterface")

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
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

-- class table NullTickable is declared before the requires
NullTickable.__index = NullTickable
NullTickable.className = "NullTickable"
NullTickable.javaClassName = "org.allbinary.game.tick.NullTickable"
NullTickable.java_implements = " TickableInterface "
NullTickable.java_interfaces = function() return {TickableInterface} end

function NullTickable:_init_fields()
    self.NAME = "NulLTickable"
end

function NullTickable._jinit(self)
    NullTickable._init_fields(self)
    return self
end

function NullTickable.new()
    return NullTickable._jinit(setmetatable({}, NullTickable))
end


function NullTickable.getInstance()
        return NullTickable.SINGLETON
end


-- throws Exception
function NullTickable:processTick(allBinaryLayerManager)
end


function NullTickable:getName()
        return self.NAME
end

NullTickable.SINGLETON = NullTickable.new()

return NullTickable

