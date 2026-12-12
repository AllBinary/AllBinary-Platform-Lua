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
-- package org.allbinary.android.input

local VirtualKeyboardFactory = {}
package.loaded["org.allbinary.android.input.VirtualKeyboardFactory"] = VirtualKeyboardFactory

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

local AndroidInfoFactory = java_lazy("org.allbinary.android.AndroidInfoFactory")
local VirtualKeyboardAPI1 = java_lazy("org.allbinary.android.input.api1.VirtualKeyboardAPI1")
local VirtualKeyboardAPI3 = java_lazy("org.allbinary.android.input.api3.VirtualKeyboardAPI3")
local Activity = java_lazy("android.app.Activity")
local VirtualKeyboard = java_lazy("org.allbinary.android.input.VirtualKeyboard")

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

-- class table VirtualKeyboardFactory is declared before the requires
VirtualKeyboardFactory.__index = VirtualKeyboardFactory
VirtualKeyboardFactory.className = "VirtualKeyboardFactory"
VirtualKeyboardFactory.javaClassName = "org.allbinary.android.input.VirtualKeyboardFactory"

function VirtualKeyboardFactory._jinit(self)
    return self
end

function VirtualKeyboardFactory.new()
    return VirtualKeyboardFactory._jinit(setmetatable({}, VirtualKeyboardFactory))
end


function VirtualKeyboardFactory.init(activity)
        local SDK_VERSION = AndroidInfoFactory.getInstance():getVersion()
        if SDK_VERSION <= 2 then
            VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboardAPI1.new(activity)
        else
            VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboardAPI3.new(activity)
        end
end


function VirtualKeyboardFactory.getInstance()
        return VirtualKeyboardFactory.virtualKeyboard
end

VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboard.NULL_VIRTUAL_KEYBOARD

return VirtualKeyboardFactory

