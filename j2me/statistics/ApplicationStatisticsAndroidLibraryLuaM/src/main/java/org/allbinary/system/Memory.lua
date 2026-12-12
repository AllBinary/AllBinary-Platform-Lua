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
-- package org.allbinary.system

local Memory = {}
package.loaded["org.allbinary.system.Memory"] = Memory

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

local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")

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

--ActualPlatform
-- class table Memory is declared before the requires
Memory.__index = Memory
Memory.className = "Memory"
Memory.javaClassName = "org.allbinary.system.Memory"

function Memory._jinit(self)
    return self
end

function Memory.new()
    return Memory._jinit(setmetatable({}, Memory))
end


function Memory.getInfo()
        local stringBuffer = StringMaker.new()
        local maxUtilizedMemoryAvailable = require("java.lang.Runtime").getRuntime():maxMemory()
        local memoryUsed = require("java.lang.Runtime").getRuntime():totalMemory()
        stringBuffer:append("APK Memory: Available: ")
        stringBuffer:appendlong(maxUtilizedMemoryAvailable)
        stringBuffer:append("/")
        stringBuffer:appendlong(java_int(require("java.lang.Runtime").getRuntime():maxMemory()))
        stringBuffer:append(" Used: ")
        stringBuffer:appendlong(memoryUsed)
        stringBuffer:append(" Free: ")
        stringBuffer:appendlong(maxUtilizedMemoryAvailable - memoryUsed)
        stringBuffer:append("/")
        stringBuffer:appendlong(java_int(require("java.lang.Runtime").getRuntime():maxMemory() - memoryUsed))
        return tostring(stringBuffer)
end

return Memory

