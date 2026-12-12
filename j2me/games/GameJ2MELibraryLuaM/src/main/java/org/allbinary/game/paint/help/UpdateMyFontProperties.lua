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
-- package org.allbinary.game.paint.help

local UpdateMyFontProperties = {}
package.loaded["org.allbinary.game.paint.help.UpdateMyFontProperties"] = UpdateMyFontProperties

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

local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table UpdateMyFontProperties is declared before the requires
UpdateMyFontProperties.__index = UpdateMyFontProperties
UpdateMyFontProperties.className = "UpdateMyFontProperties"
UpdateMyFontProperties.javaClassName = "org.allbinary.game.paint.help.UpdateMyFontProperties"

function UpdateMyFontProperties:_init_fields()
    self.actionStringArray = StringUtil.getInstance():getArrayInstance()
    self.keymappingBeginWidthArray = NullUtil.getInstance().NULL_INT_ARRAY
    self.actionStringDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY
    self.inputDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
    self.sepArray = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY_OF_ARRAYS
    self.sepWidthArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
    if self.charHeight == nil then self.charHeight = 0 end
end

function UpdateMyFontProperties._jinit(self)
    UpdateMyFontProperties._init_fields(self)
    return self
end

function UpdateMyFontProperties.new()
    return UpdateMyFontProperties._jinit(setmetatable({}, UpdateMyFontProperties))
end

return UpdateMyFontProperties

