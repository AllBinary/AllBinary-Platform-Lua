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
-- package org.allbinary.game.layer

local LayerPlacementTypeFactory = {}
package.loaded["org.allbinary.game.layer.LayerPlacementTypeFactory"] = LayerPlacementTypeFactory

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

local DirectionFactory = java_lazy("org.allbinary.direction.DirectionFactory")
local LayerPlacementType = java_lazy("org.allbinary.game.layer.LayerPlacementType")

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

-- class table LayerPlacementTypeFactory is declared before the requires
LayerPlacementTypeFactory.__index = LayerPlacementTypeFactory
LayerPlacementTypeFactory.className = "LayerPlacementTypeFactory"
LayerPlacementTypeFactory.javaClassName = "org.allbinary.game.layer.LayerPlacementTypeFactory"

function LayerPlacementTypeFactory:_init_fields()
    self.MAP = LayerPlacementType.new(require("java.lang.Integer").MAX_VALUE)
    self.LEFT = LayerPlacementType.new(DirectionFactory.getInstance().LEFT:getValue())
    self.DOWN = LayerPlacementType.new(DirectionFactory.getInstance().DOWN:getValue())
    self.UP = LayerPlacementType.new(DirectionFactory.getInstance().UP:getValue())
    self.RIGHT = LayerPlacementType.new(DirectionFactory.getInstance().RIGHT:getValue())
end

function LayerPlacementTypeFactory._jinit(self)
    LayerPlacementTypeFactory._init_fields(self)
    return self
end

function LayerPlacementTypeFactory.new()
    return LayerPlacementTypeFactory._jinit(setmetatable({}, LayerPlacementTypeFactory))
end


function LayerPlacementTypeFactory.getInstance()
        return LayerPlacementTypeFactory.instance_f
end

LayerPlacementTypeFactory.instance_f = LayerPlacementTypeFactory.new()

return LayerPlacementTypeFactory

