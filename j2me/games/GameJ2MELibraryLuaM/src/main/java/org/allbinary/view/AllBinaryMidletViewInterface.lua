-- Generated Code Do Not Modify
-- package org.allbinary.view

local AllBinaryMidletViewInterface = {}
package.loaded["org.allbinary.view.AllBinaryMidletViewInterface"] = AllBinaryMidletViewInterface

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

local GameInitializedListenerInterface = require("org.allbinary.game.configuration.event.GameInitializedListenerInterface")
local DemoGameMidletEventListener = require("org.allbinary.game.midlet.DemoGameMidletEventListener")
local MidletCompositeInterface = require("org.allbinary.midlet.MidletCompositeInterface")
local EmulatorViewInterface = require("org.allbinary.view.EmulatorViewInterface")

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

-- Java interface
-- class table AllBinaryMidletViewInterface is declared before the requires
AllBinaryMidletViewInterface.__index = AllBinaryMidletViewInterface
AllBinaryMidletViewInterface.className = "AllBinaryMidletViewInterface"
AllBinaryMidletViewInterface.javaClassName = "org.allbinary.view.AllBinaryMidletViewInterface"
setmetatable(AllBinaryMidletViewInterface, {__index = MidletCompositeInterface})
AllBinaryMidletViewInterface.java_interfaces = function() return {MidletCompositeInterface, EmulatorViewInterface, DemoGameMidletEventListener, GameInitializedListenerInterface} end


function AllBinaryMidletViewInterface:onResume()
    error("abstract method onResume")
end


function AllBinaryMidletViewInterface:onPause()
    error("abstract method onPause")
end


function AllBinaryMidletViewInterface:onDestroy()
    error("abstract method onDestroy")
end

return AllBinaryMidletViewInterface

