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
-- package org.allbinary.graphics

local Line = {}
package.loaded["org.allbinary.graphics.Line"] = Line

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

local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")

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

-- class table Line is declared before the requires
Line.__index = Line
Line.className = "Line"
Line.javaClassName = "org.allbinary.graphics.Line"

function Line:_init_fields()
    if self.p1 == nil then self.p1 = nil end
    if self.p2 == nil then self.p2 = nil end
    if self.deltaX == nil then self.deltaX = 0.0 end
    if self.deltaY == nil then self.deltaY = 0.0 end
end


function Line._jinit(self, p1, p2)
    Line._init_fields(self)
        self.p1 = PointFactory.getInstance().ZERO_ZERO
        self.p2 = self.p1
        self:setP1(p1)
        self:setP2(p2)
    return self
end

function Line.new(...)
    local self = setmetatable({}, Line)
    Line._jinit(self, ...)
    return self
end


function Line:getGradient()
        return self:getDeltaY() / self:getDeltaX()
end


function Line:update()
        self.deltaX = (self:getP1():getX() + 0.0) - self:getP2():getX()
        self.deltaY = (self:getP1():getY() + 0.0) - self:getP2():getY()
end


function Line:getDeltaX()
        return self.deltaX
end


function Line:getDeltaY()
        return self.deltaY
end


function Line:getP1()
        return self.p1
end


function Line:getP2()
        return self.p2
end


function Line:setP1(p1)
        self.p1 = p1
        self:update()
end


function Line:setP2(p2)
        self.p2 = p2
        self:update()
end

return Line

