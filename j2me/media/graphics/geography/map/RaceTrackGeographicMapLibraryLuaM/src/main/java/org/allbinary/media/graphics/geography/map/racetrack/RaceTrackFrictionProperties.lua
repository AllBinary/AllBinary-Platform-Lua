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

local RaceTrackFrictionProperties = {}
package.loaded["org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties"] = RaceTrackFrictionProperties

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

local FrictionData = java_lazy("org.allbinary.game.physics.friction.FrictionData")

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

-- class table RaceTrackFrictionProperties is declared before the requires
RaceTrackFrictionProperties.__index = RaceTrackFrictionProperties
RaceTrackFrictionProperties.className = "RaceTrackFrictionProperties"
RaceTrackFrictionProperties.javaClassName = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties"

function RaceTrackFrictionProperties:_init_fields()
    if self.ROAD_FRICTION_NOMINATOR == nil then self.ROAD_FRICTION_NOMINATOR = 0 end
    if self.GROUND_FRICTION_NOMINATOR == nil then self.GROUND_FRICTION_NOMINATOR = 0 end
end


function RaceTrackFrictionProperties._jinit(self, roadFriction, groundFriction)
    RaceTrackFrictionProperties._init_fields(self)
        self.ROAD_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - roadFriction
        self.GROUND_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - groundFriction
    return self
end

function RaceTrackFrictionProperties.new(...)
    local self = setmetatable({}, RaceTrackFrictionProperties)
    RaceTrackFrictionProperties._jinit(self, ...)
    return self
end


function RaceTrackFrictionProperties:getRoadFrictionNominator()
        return self.ROAD_FRICTION_NOMINATOR
end


function RaceTrackFrictionProperties:getGroundFrictionNominator()
        return self.GROUND_FRICTION_NOMINATOR
end

return RaceTrackFrictionProperties

