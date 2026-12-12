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

local PathFinderGraphVisitorBase = {}
package.loaded["org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase"] = PathFinderGraphVisitorBase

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

--1.4.2
-- class table PathFinderGraphVisitorBase is declared before the requires
PathFinderGraphVisitorBase.__index = PathFinderGraphVisitorBase
PathFinderGraphVisitorBase.className = "PathFinderGraphVisitorBase"
PathFinderGraphVisitorBase.javaClassName = "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase"

function PathFinderGraphVisitorBase._jinit(self)
    return self
end

function PathFinderGraphVisitorBase.new()
    return PathFinderGraphVisitorBase._jinit(setmetatable({}, PathFinderGraphVisitorBase))
end


-- throws Exception
function PathFinderGraphVisitorBase:visit(graph, startPathFindingNodeList, endPathFindingNodeList)
        error(require("java.lang.RuntimeException").new(), 0)
end


-- throws Exception
function PathFinderGraphVisitorBase:fixPath(startPathFindingNodeList, endPathFindingNodeList, pathList)
        error(require("java.lang.RuntimeException").new(), 0)
end


function PathFinderGraphVisitorBase:isValid(graphPath)
        error(require("java.lang.RuntimeException").new(), 0)
end


function PathFinderGraphVisitorBase:getInvalidReason(graphPath)
        error(require("java.lang.RuntimeException").new(), 0)
end

return PathFinderGraphVisitorBase

