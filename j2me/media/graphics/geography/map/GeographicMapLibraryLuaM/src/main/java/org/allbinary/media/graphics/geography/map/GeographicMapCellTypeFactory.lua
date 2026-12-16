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
-- package org.allbinary.media.graphics.geography.map

local GeographicMapCellTypeFactory = {}
package.loaded["org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"] = GeographicMapCellTypeFactory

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

local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local GeographicMapCellType = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellType")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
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

-- class table GeographicMapCellTypeFactory is declared before the requires
GeographicMapCellTypeFactory.__index = GeographicMapCellTypeFactory
GeographicMapCellTypeFactory.className = "GeographicMapCellTypeFactory"
GeographicMapCellTypeFactory.javaClassName = "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"

function GeographicMapCellTypeFactory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory = java_new_array(nil, 512)
end

function GeographicMapCellTypeFactory._jinit(self)
    GeographicMapCellTypeFactory._init_fields(self)
    return self
end

function GeographicMapCellTypeFactory.new()
    return GeographicMapCellTypeFactory._jinit(setmetatable({}, GeographicMapCellTypeFactory))
end


function GeographicMapCellTypeFactory.getInstance()
        return GeographicMapCellTypeFactory.instance_f
end


function GeographicMapCellTypeFactory:get(type)
        return self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory[type + 1]
end


function GeographicMapCellTypeFactory:getGeographicMapCellTypeArray()
        return self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory
end


function GeographicMapCellTypeFactory:getStartType()
        error(require("java.lang.RuntimeException").new(), 0)
end


function GeographicMapCellTypeFactory:getEndType()
        error(require("java.lang.RuntimeException").new(), 0)
end


function GeographicMapCellTypeFactory:getEmptyType()
        error(require("java.lang.RuntimeException").new(), 0)
end


function GeographicMapCellTypeFactory:isPath(cellType)
        error(require("java.lang.RuntimeException").new(), 0)
end

GeographicMapCellTypeFactory.instance_f = GeographicMapCellTypeFactory.new()

return GeographicMapCellTypeFactory

