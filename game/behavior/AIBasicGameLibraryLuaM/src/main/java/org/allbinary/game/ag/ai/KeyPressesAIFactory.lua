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
-- package org.allbinary.game.ag.ai

local KeyPressesAIFactory = {}
package.loaded["org.allbinary.game.ag.ai.KeyPressesAIFactory"] = KeyPressesAIFactory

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

local ArtificialIntelligenceInterface = java_lazy("org.allbinary.ai.ArtificialIntelligenceInterface")
local ArtificialIntelligenceInterfaceFactoryInterface = java_lazy("org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface")
local InputFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.InputFeatureFactory")
local GameInput = java_lazy("org.allbinary.game.input.GameInput")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local KeyPressesAI = java_lazy("org.allbinary.game.ag.ai.KeyPressesAI")
local MultiKeyPressesAI = java_lazy("org.allbinary.game.ag.ai.MultiKeyPressesAI")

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

-- class table KeyPressesAIFactory is declared before the requires
KeyPressesAIFactory.__index = KeyPressesAIFactory
KeyPressesAIFactory.className = "KeyPressesAIFactory"
KeyPressesAIFactory.javaClassName = "org.allbinary.game.ag.ai.KeyPressesAIFactory"
KeyPressesAIFactory.java_implements = " ArtificialIntelligenceInterfaceFactoryInterface "
KeyPressesAIFactory.java_interfaces = function() return {ArtificialIntelligenceInterfaceFactoryInterface} end

function KeyPressesAIFactory._jinit(self)
    return self
end

function KeyPressesAIFactory.new()
    return KeyPressesAIFactory._jinit(setmetatable({}, KeyPressesAIFactory))
end


-- throws Exception
function KeyPressesAIFactory:getInstance(hashtable, ownerLayerInterface, gameInput)
        local isSingleKeyProcessing = InputFeatureFactory.getInstance():isSingleKeyProcessing()
        if isSingleKeyProcessing then
            return KeyPressesAI.new(hashtable, ownerLayerInterface, gameInput)
        else
            return MultiKeyPressesAI.new(hashtable, ownerLayerInterface, gameInput)
        end
end

return KeyPressesAIFactory

