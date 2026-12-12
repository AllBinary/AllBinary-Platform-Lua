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
-- package org.allbinary.input.motion

local AllMotionRecognizer = {}
package.loaded["org.allbinary.input.motion.AllMotionRecognizer"] = AllMotionRecognizer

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

-- class table AllMotionRecognizer is declared before the requires
AllMotionRecognizer.__index = AllMotionRecognizer
AllMotionRecognizer.className = "AllMotionRecognizer"
AllMotionRecognizer.javaClassName = "org.allbinary.input.motion.AllMotionRecognizer"

function AllMotionRecognizer:_init_fields()
    if self.id == nil then self.id = 0 end
end


function AllMotionRecognizer._jinit(self)
    AllMotionRecognizer._init_fields(self)
        self.id = (function() local value = AllMotionRecognizer.index AllMotionRecognizer.index = value + 1 return value end)()
    return self
end

function AllMotionRecognizer.new(...)
    local self = setmetatable({}, AllMotionRecognizer)
    AllMotionRecognizer._jinit(self, ...)
    return self
end


-- throws Exception
function AllMotionRecognizer:processStartMotionEvent(x, y, deviceId, modifiers)
end


-- throws Exception
function AllMotionRecognizer:processEndMotionEvent(x, y, deviceId, modifiers)
end


-- throws Exception
function AllMotionRecognizer:processDraggedMotionEvent(x, y, deviceId, modifiers)
end


-- throws Exception
function AllMotionRecognizer:processMovedMotionEvent(x, y, deviceId, modifiers)
end


-- throws Exception
function AllMotionRecognizer:processScrolledMotionEvent(x, y, deviceId, modifiers)
end


function AllMotionRecognizer:getId()
        return self.id
end

AllMotionRecognizer.index = 0

return AllMotionRecognizer

