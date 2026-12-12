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
-- package org.allbinary.logic.util.event

local AllBinaryEventObject = {}
package.loaded["org.allbinary.logic.util.event.AllBinaryEventObject"] = AllBinaryEventObject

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
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local JsMethod = java_lazy("jsinterop.annotations.JsMethod")
local JsConstructor = java_lazy("jsinterop.annotations.JsConstructor")
local JsProperty = java_lazy("jsinterop.annotations.JsProperty")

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

-- class table AllBinaryEventObject is declared before the requires
AllBinaryEventObject.__index = AllBinaryEventObject
AllBinaryEventObject.className = "AllBinaryEventObject"
AllBinaryEventObject.javaClassName = "org.allbinary.logic.util.event.AllBinaryEventObject"

function AllBinaryEventObject:_init_fields()
    if self.source == nil then self.source = nil end
end


function AllBinaryEventObject._jinit(self, anyType)
    AllBinaryEventObject._init_fields(self)
        self.source = anyType
    return self
end

function AllBinaryEventObject.new(...)
    local self = setmetatable({}, AllBinaryEventObject)
    AllBinaryEventObject._jinit(self, ...)
    return self
end


function AllBinaryEventObject:getSource()
        return self.source
end


function AllBinaryEventObject:setSource(source)
        self.source = source
end

AllBinaryEventObject.NULL_EVENT = AllBinaryEventObject.new(NullUtil.getInstance().NULL_OBJECT)

return AllBinaryEventObject

