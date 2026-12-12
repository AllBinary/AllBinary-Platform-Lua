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
-- package org.allbinary.game.collision

local CollidableInterface = {}
package.loaded["org.allbinary.game.collision.CollidableInterface"] = CollidableInterface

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

local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local NamedInterface = require("org.allbinary.layer.NamedInterface")
local CollisionType = java_lazy("org.allbinary.game.collision.CollisionType")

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

-- Java interface
-- class table CollidableInterface is declared before the requires
CollidableInterface.__index = CollidableInterface
CollidableInterface.className = "CollidableInterface"
CollidableInterface.javaClassName = "org.allbinary.game.collision.CollidableInterface"
setmetatable(CollidableInterface, {__index = NamedInterface})
CollidableInterface.java_interfaces = function() return {NamedInterface} end


-- throws Exception
function CollidableInterface:isCollidable(ownerLayer)
    error("abstract method isCollidable")
end


-- throws Exception
function CollidableInterface:isCollision(ownerLayer, collidableInterfaceCompositeInterface)
    error("abstract method isCollision")
end


-- throws Exception
function CollidableInterface:collide(ownerLayer, collidableInterfaceCompositeInterface)
    error("abstract method collide")
end


function CollidableInterface:getCollisionTypeWith(layerInterface)
    error("abstract method getCollisionTypeWith")
end

return CollidableInterface

