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

local PathFindingNodeCostInfoData = {}
package.loaded["org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData"] = PathFindingNodeCostInfoData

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

-- class table PathFindingNodeCostInfoData is declared before the requires
PathFindingNodeCostInfoData.__index = PathFindingNodeCostInfoData
PathFindingNodeCostInfoData.className = "PathFindingNodeCostInfoData"
PathFindingNodeCostInfoData.javaClassName = "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData"

function PathFindingNodeCostInfoData:_init_fields()
    self.MAX_TOTAL_COST = require("java.lang.Integer").MAX_VALUE
    self.MAX_NODE_COST = java_idiv(require("java.lang.Integer").MAX_VALUE, 10000)
end


function PathFindingNodeCostInfoData.getInstance()
        return PathFindingNodeCostInfoData.instance_f
end


function PathFindingNodeCostInfoData._jinit(self)
    PathFindingNodeCostInfoData._init_fields(self)
    return self
end

function PathFindingNodeCostInfoData.new(...)
    local self = setmetatable({}, PathFindingNodeCostInfoData)
    PathFindingNodeCostInfoData._jinit(self, ...)
    return self
end

PathFindingNodeCostInfoData.instance_f = PathFindingNodeCostInfoData.new()

return PathFindingNodeCostInfoData

