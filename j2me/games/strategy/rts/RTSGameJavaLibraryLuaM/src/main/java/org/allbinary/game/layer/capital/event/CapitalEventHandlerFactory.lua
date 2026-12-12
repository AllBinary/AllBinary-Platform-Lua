-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2003 AllBinary 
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
-- package org.allbinary.game.layer.capital.event

local CapitalEventHandlerFactory = {}
package.loaded["org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory"] = CapitalEventHandlerFactory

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

local Group = java_lazy("org.allbinary.game.identification.Group")
local CapitalEventHandler = java_lazy("org.allbinary.game.layer.capital.event.CapitalEventHandler")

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

-- class table CapitalEventHandlerFactory is declared before the requires
CapitalEventHandlerFactory.__index = CapitalEventHandlerFactory
CapitalEventHandlerFactory.className = "CapitalEventHandlerFactory"
CapitalEventHandlerFactory.javaClassName = "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory"

function CapitalEventHandlerFactory._jinit(self)
    return self
end

function CapitalEventHandlerFactory.new()
    return CapitalEventHandlerFactory._jinit(setmetatable({}, CapitalEventHandlerFactory))
end


function CapitalEventHandlerFactory.getInstance(groupInterface)
        local groupId = java_int(groupInterface:getGroupId())
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId + 1]
end


function CapitalEventHandlerFactory.removeAll()
        for index = (CapitalEventHandlerFactory.capitalEventHandlerArray.n or #CapitalEventHandlerFactory.capitalEventHandlerArray) - 1, 0, -1 do
            CapitalEventHandlerFactory.capitalEventHandlerArray[index + 1]:removeAllListeners()
        end
end

CapitalEventHandlerFactory.capitalEventHandlerArray = java_new_array(nil, 10)


do -- Java static initializer
        for index = (CapitalEventHandlerFactory.capitalEventHandlerArray.n or #CapitalEventHandlerFactory.capitalEventHandlerArray) - 1, 0, -1 do
            CapitalEventHandlerFactory.capitalEventHandlerArray[index + 1] = CapitalEventHandler.new()
        end
end

return CapitalEventHandlerFactory

