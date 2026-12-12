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
-- package org.allbinary.media.graphics.geography.pathfinding

local PathGenerator = {}
package.loaded["org.allbinary.media.graphics.geography.pathfinding.PathGenerator"] = PathGenerator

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
local GeographicMapCellHistory = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellHistory")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local PathGeneratorInterface = require("org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface")
local GeographicPathFinderBase = java_lazy("org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase")
local MultipassState = java_lazy("org.allbinary.media.graphics.geography.pathfinding.MultipassState")
local PathFindingInfo = java_lazy("org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo")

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

-- class table PathGenerator is declared before the requires
PathGenerator.__index = PathGenerator
PathGenerator.className = "PathGenerator"
PathGenerator.javaClassName = "org.allbinary.media.graphics.geography.pathfinding.PathGenerator"
PathGenerator.java_implements = " PathGeneratorInterface "
PathGenerator.java_interfaces = function() return {PathGeneratorInterface} end


function PathGenerator.getInstance()
        return PathGenerator.SINGLETON
end


function PathGenerator._jinit(self)
    return self
end

function PathGenerator.new(...)
    local self = setmetatable({}, PathGenerator)
    PathGenerator._jinit(self, ...)
    return self
end


-- throws Exception
function PathGenerator:init(geographicMapInterface, totalPaths)
end


-- throws Exception
function PathGenerator:getInstanceNoCache(geographicMapInterface, pathFindingInfo, totalPaths)
        local geographicMapCellPositionBasicArrayList = self:create(geographicMapInterface, pathFindingInfo, totalPaths)
        return geographicMapCellPositionBasicArrayList
end


-- throws Exception
function PathGenerator:createList(geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths)
        error(require("java.lang.RuntimeException").new(), 0)
end


-- throws Exception
function PathGenerator:create(geographicMapInterface, pathFindingInfo, totalPaths)
        local startPathFindingNodeList = pathFindingInfo:getStartPathFindingNodeList()
        local endPathFindingNodeList = pathFindingInfo:getEndPathFindingNodeList()
        local geographicPathFinderInterface = pathFindingInfo:getPathFinder()
        local geographicMapCellPositionBasicArrayList = geographicPathFinderInterface:searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        return geographicMapCellPositionBasicArrayList
end


-- throws Exception
function PathGenerator:createN(geographicMapInterface, pathFindingInfo, totalPaths, multipassState)
        local startPathFindingNodeList = pathFindingInfo:getStartPathFindingNodeList()
        local endPathFindingNodeList = pathFindingInfo:getEndPathFindingNodeList()
        local geographicPathFinderInterface = pathFindingInfo:getPathFinder()
        local geographicMapCellPositionBasicArrayList = geographicPathFinderInterface:searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
        return geographicMapCellPositionBasicArrayList
end


-- throws Exception
function PathGenerator:isValid(pathList, geographicMapCellHistory)
        error(require("java.lang.RuntimeException").new(), 0)
end

PathGenerator.SINGLETON = PathGenerator.new()

return PathGenerator

