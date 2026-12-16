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

local SimpleGeographicMapCellPositionFactory = {}
package.loaded["org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"] = SimpleGeographicMapCellPositionFactory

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

local GeographicMapCellPositionFactoryInterface = require("org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")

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

-- class table SimpleGeographicMapCellPositionFactory is declared before the requires
SimpleGeographicMapCellPositionFactory.__index = SimpleGeographicMapCellPositionFactory
SimpleGeographicMapCellPositionFactory.className = "SimpleGeographicMapCellPositionFactory"
SimpleGeographicMapCellPositionFactory.javaClassName = "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"
SimpleGeographicMapCellPositionFactory.java_implements = " GeographicMapCellPositionFactoryInterface "
SimpleGeographicMapCellPositionFactory.java_interfaces = function() return {GeographicMapCellPositionFactoryInterface} end

function SimpleGeographicMapCellPositionFactory._jinit(self)
    return self
end

function SimpleGeographicMapCellPositionFactory.new()
    return SimpleGeographicMapCellPositionFactory._jinit(setmetatable({}, SimpleGeographicMapCellPositionFactory))
end


function SimpleGeographicMapCellPositionFactory:getInstance(geographicMapInterface, i_column, i_row, columns, rows, width, height)
        return GeographicMapCellPosition.new(i_column, i_row, columns, rows, width, height)
end

SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION = GeographicMapCellPosition.new(-1, -1, -1, -1, -1, -1)

return SimpleGeographicMapCellPositionFactory

