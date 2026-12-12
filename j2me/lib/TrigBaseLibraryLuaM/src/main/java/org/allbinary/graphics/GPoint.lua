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

local GPoint = {}
package.loaded["org.allbinary.graphics.GPoint"] = GPoint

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

local JsType = java_lazy("jsinterop.annotations.JsType")
local JsMethod = java_lazy("jsinterop.annotations.JsMethod")
local JsConstructor = java_lazy("jsinterop.annotations.JsConstructor")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local PositionStrings = java_lazy("org.allbinary.math.PositionStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")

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

-- class table GPoint is declared before the requires
GPoint.__index = GPoint
GPoint.className = "GPoint"
GPoint.javaClassName = "org.allbinary.graphics.GPoint"

function GPoint:_init_fields()
    if self.x == nil then self.x = 0 end
    if self.y == nil then self.y = 0 end
    if self.z == nil then self.z = 0 end
end


function GPoint.getInstance(point)
        return GPoint.new(point:getX(), point:getY(), point:getZ())
end


function GPoint._jinit(self, x, y, z)
    GPoint._init_fields(self)
        self.x = x
        self.y = y
        self.z = z
    return self
end

function GPoint.new(...)
    local self = setmetatable({}, GPoint)
    GPoint._jinit(self, ...)
    return self
end


function GPoint:getX()
        return self.x
end


function GPoint:getY()
        return self.y
end


function GPoint:getZ()
        return self.z
end


function GPoint:getRawX()
        return self.x
end


function GPoint:getRawY()
        return self.y
end


function GPoint:getRawZ()
        return self.z
end


function GPoint:toString()
        return GPoint.toStringStatic(self:getX(), self:getY(), self:getZ())
end
GPoint.__tostring = function(self) return self:toString() end


function GPoint.toStringStatic(x, y, z)
        local stringBuffer = StringMaker.new()
        local positionStrings = PositionStrings.getInstance()
        stringBuffer:append(GPoint.POINT_LABEL)
        stringBuffer:append(positionStrings.X_LABEL)
        stringBuffer:appendint(x)
        stringBuffer:append(CommonSeps.getInstance().SPACE)
        stringBuffer:append(positionStrings.Y_LABEL)
        stringBuffer:appendint(y)
        stringBuffer:append(CommonSeps.getInstance().SPACE)
        stringBuffer:append(positionStrings.Z_LABEL)
        stringBuffer:appendint(z)
        return tostring(stringBuffer)
end

GPoint.POINT_LABEL = "Point: "

return GPoint

