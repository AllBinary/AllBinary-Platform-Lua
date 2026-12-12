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
-- package org.allbinary.graphics.displayable.screen

local AboutCommandProcessor = {}
package.loaded["org.allbinary.graphics.displayable.screen.AboutCommandProcessor"] = AboutCommandProcessor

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

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local Command = java_lazy("javax.microedition.lcdui.Command")
local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")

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

-- class table AboutCommandProcessor is declared before the requires
AboutCommandProcessor.__index = AboutCommandProcessor
AboutCommandProcessor.className = "AboutCommandProcessor"
AboutCommandProcessor.javaClassName = "org.allbinary.graphics.displayable.screen.AboutCommandProcessor"

function AboutCommandProcessor._jinit(self)
    return self
end

function AboutCommandProcessor.new()
    return AboutCommandProcessor._jinit(setmetatable({}, AboutCommandProcessor))
end


function AboutCommandProcessor.getInstance()
        return AboutCommandProcessor.instance_f
end


function AboutCommandProcessor:process(midletCommandListener, command, canvas)
        midletCommandListener:commandAction(command, canvas)
end

AboutCommandProcessor.instance_f = AboutCommandProcessor.new()

return AboutCommandProcessor

