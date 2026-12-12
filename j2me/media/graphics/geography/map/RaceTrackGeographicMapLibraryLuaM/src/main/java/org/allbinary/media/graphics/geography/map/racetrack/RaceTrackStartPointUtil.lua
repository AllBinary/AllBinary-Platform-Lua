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
-- package org.allbinary.media.graphics.geography.map.racetrack

local RaceTrackStartPointUtil = {}
package.loaded["org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil"] = RaceTrackStartPointUtil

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

local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local PathFindingInfo = java_lazy("org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo")
local PathFindingNode = java_lazy("org.allbinary.media.graphics.geography.pathfinding.PathFindingNode")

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

-- class table RaceTrackStartPointUtil is declared before the requires
RaceTrackStartPointUtil.__index = RaceTrackStartPointUtil
RaceTrackStartPointUtil.className = "RaceTrackStartPointUtil"
RaceTrackStartPointUtil.javaClassName = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil"

function RaceTrackStartPointUtil._jinit(self)
    return self
end

function RaceTrackStartPointUtil.new()
    return RaceTrackStartPointUtil._jinit(setmetatable({}, RaceTrackStartPointUtil))
end


-- throws Exception
function RaceTrackStartPointUtil.get(geographicMapInterface, pathFindingInfo, index)
        local list = pathFindingInfo:getStartPathFindingNodeList()
        local startPathFindingNode = list:get(index)
        local geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
        local point = geographicMapCellPosition:getPoint()
        return PointFactory.getInstance():createXY(point:getX(), point:getY() + geographicMapInterface:getAllBinaryTiledLayer():getHalfCellHeight())
end

return RaceTrackStartPointUtil

