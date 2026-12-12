-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.game.layer

local GeographicMapCellPositionAreaBase = {}
package.loaded["org.allbinary.game.layer.GeographicMapCellPositionAreaBase"] = GeographicMapCellPositionAreaBase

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

local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GeographicMapCellPositionAreaInterface = require("org.allbinary.game.layer.GeographicMapCellPositionAreaInterface")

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

-- class table GeographicMapCellPositionAreaBase is declared before the requires
GeographicMapCellPositionAreaBase.__index = GeographicMapCellPositionAreaBase
GeographicMapCellPositionAreaBase.className = "GeographicMapCellPositionAreaBase"
GeographicMapCellPositionAreaBase.javaClassName = "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"
GeographicMapCellPositionAreaBase.java_implements = " GeographicMapCellPositionAreaInterface "
GeographicMapCellPositionAreaBase.java_interfaces = function() return {GeographicMapCellPositionAreaInterface} end

function GeographicMapCellPositionAreaBase._jinit(self)
    return self
end

function GeographicMapCellPositionAreaBase.new()
    return GeographicMapCellPositionAreaBase._jinit(setmetatable({}, GeographicMapCellPositionAreaBase))
end


function GeographicMapCellPositionAreaBase:getNextSurroundingGeographicMapCellPosition()
        error(require("java.lang.RuntimeException").new(), 0)
end


function GeographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList()
        error(require("java.lang.RuntimeException").new(), 0)
end


function GeographicMapCellPositionAreaBase:getSurroundingGeographicMapCellPositionList()
        error(require("java.lang.RuntimeException").new(), 0)
end


-- throws Exception
function GeographicMapCellPositionAreaBase:update(geographicMapInterface)
        error(require("java.lang.RuntimeException").new(), 0)
end

GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = GeographicMapCellPositionAreaBase.new()

return GeographicMapCellPositionAreaBase

