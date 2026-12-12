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
-- package org.allbinary.graphics.displayable.screen

local ScreenRepaintProcessorFactory = {}
package.loaded["org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory"] = ScreenRepaintProcessorFactory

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

local Displayable = java_lazy("javax.microedition.lcdui.Displayable")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local Processor = java_lazy("org.allbinary.canvas.Processor")
local ScreenRepaintProcessor = java_lazy("org.allbinary.graphics.displayable.screen.ScreenRepaintProcessor")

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

-- class table ScreenRepaintProcessorFactory is declared before the requires
ScreenRepaintProcessorFactory.__index = ScreenRepaintProcessorFactory
ScreenRepaintProcessorFactory.className = "ScreenRepaintProcessorFactory"
ScreenRepaintProcessorFactory.javaClassName = "org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory"


function ScreenRepaintProcessorFactory.getInstance()
        return ScreenRepaintProcessorFactory.instance_f
end


function ScreenRepaintProcessorFactory._jinit(self)
    return self
end

function ScreenRepaintProcessorFactory.new(...)
    local self = setmetatable({}, ScreenRepaintProcessorFactory)
    ScreenRepaintProcessorFactory._jinit(self, ...)
    return self
end


function ScreenRepaintProcessorFactory:create(displayable)
        if not (J2MEUtil.isJ2ME()) then
            return ScreenRepaintProcessor.new(displayable)
        else
            return Processor.getInstance()
        end
end

ScreenRepaintProcessorFactory.instance_f = ScreenRepaintProcessorFactory.new()

return ScreenRepaintProcessorFactory

