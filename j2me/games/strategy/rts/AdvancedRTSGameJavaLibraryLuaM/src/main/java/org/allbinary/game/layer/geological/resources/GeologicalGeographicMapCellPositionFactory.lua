-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2002 AllBinary 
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
-- package org.allbinary.game.layer.geological.resources

local GeologicalGeographicMapCellPositionFactory = {}
package.loaded["org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory"] = GeologicalGeographicMapCellPositionFactory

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

local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCellPositionFactoryInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface")
local GeologicalGeographicMapCellPosition = java_lazy("org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition")
local GeologicalResource = java_lazy("org.allbinary.game.layer.geological.resources.GeologicalResource")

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

-- class table GeologicalGeographicMapCellPositionFactory is declared before the requires
GeologicalGeographicMapCellPositionFactory.__index = GeologicalGeographicMapCellPositionFactory
GeologicalGeographicMapCellPositionFactory.className = "GeologicalGeographicMapCellPositionFactory"
GeologicalGeographicMapCellPositionFactory.javaClassName = "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory"
GeologicalGeographicMapCellPositionFactory.java_implements = " GeographicMapCellPositionFactoryInterface "
GeologicalGeographicMapCellPositionFactory.java_interfaces = function() return {GeographicMapCellPositionFactoryInterface} end

function GeologicalGeographicMapCellPositionFactory:_init_fields()
    if self.resourcePerMapCellType == nil then self.resourcePerMapCellType = nil end
end


function GeologicalGeographicMapCellPositionFactory._jinit(self, resourcePerMapCellType)
    GeologicalGeographicMapCellPositionFactory._init_fields(self)
        self.resourcePerMapCellType = resourcePerMapCellType
    return self
end

function GeologicalGeographicMapCellPositionFactory.new(...)
    local self = setmetatable({}, GeologicalGeographicMapCellPositionFactory)
    GeologicalGeographicMapCellPositionFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GeologicalGeographicMapCellPositionFactory:getInstance(geographicMapInterface, i_column, i_row, columns, rows, width, height)
        local tiledLayer = geographicMapInterface:getAllBinaryTiledLayer()
        local resources = self.resourcePerMapCellType[tiledLayer:getCell(i_column, i_row) + 1] + MyRandomFactory.getInstance():getAbsoluteNextInt(1000)
        return GeologicalGeographicMapCellPosition.new(i_column, i_row, columns, rows, width, height, GeologicalResource.new(resources))
end

return GeologicalGeographicMapCellPositionFactory

