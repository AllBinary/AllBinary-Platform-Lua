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
-- package org.allbinary.game.physics.acceleration

local BasicAccelerationProperties = {}
package.loaded["org.allbinary.game.physics.acceleration.BasicAccelerationProperties"] = BasicAccelerationProperties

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

-- class table BasicAccelerationProperties is declared before the requires
BasicAccelerationProperties.__index = BasicAccelerationProperties
BasicAccelerationProperties.className = "BasicAccelerationProperties"
BasicAccelerationProperties.javaClassName = "org.allbinary.game.physics.acceleration.BasicAccelerationProperties"

function BasicAccelerationProperties:_init_fields()
    if self.forward_f == nil then self.forward_f = 0 end
    if self.reverse == nil then self.reverse = 0 end
end


function BasicAccelerationProperties._jinit(self, forward, reverse)
    BasicAccelerationProperties._init_fields(self)
        self:setForward(forward)
        self:setReverse(reverse)
    return self
end

function BasicAccelerationProperties.new(...)
    local self = setmetatable({}, BasicAccelerationProperties)
    BasicAccelerationProperties._jinit(self, ...)
    return self
end


function BasicAccelerationProperties:setReverse(reverse)
        self.reverse = reverse
end


function BasicAccelerationProperties:getReverse()
        return self.reverse
end


function BasicAccelerationProperties:setForward(forward)
        self.forward_f = forward
end


function BasicAccelerationProperties:getForward()
        return self.forward_f
end

return BasicAccelerationProperties

