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
-- package org.allbinary.string

local CommonPhoneStrings = {}
package.loaded["org.allbinary.string.CommonPhoneStrings"] = CommonPhoneStrings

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

local JsType = java_lazy("jsinterop.annotations.JsType")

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

-- class table CommonPhoneStrings is declared before the requires
CommonPhoneStrings.__index = CommonPhoneStrings
CommonPhoneStrings.className = "CommonPhoneStrings"
CommonPhoneStrings.javaClassName = "org.allbinary.string.CommonPhoneStrings"

function CommonPhoneStrings:_init_fields()
    self.UP = "UP"
    self.DOWN = "DOWN"
    self.LEFT = "LEFT"
    self.RIGHT = "RIGHT"
    self.ZERO = "0"
    self.ONE = "1"
    self.TWO = "2"
    self.THREE = "3"
    self.FOUR = "4"
    self.FIVE = "5"
    self.SIX = "6"
    self.SEVEN = "7"
    self.EIGHT = "8"
    self.NINE = "9"
    self.POUND = "#"
    self.STAR = "*"
    self.FIRE = "FIRE"
end

function CommonPhoneStrings._jinit(self)
    CommonPhoneStrings._init_fields(self)
    return self
end

function CommonPhoneStrings.new()
    return CommonPhoneStrings._jinit(setmetatable({}, CommonPhoneStrings))
end


function CommonPhoneStrings.getInstance()
        return CommonPhoneStrings.instance_f
end

CommonPhoneStrings.instance_f = CommonPhoneStrings.new()

return CommonPhoneStrings

