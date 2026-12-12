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
-- package org.allbinary.math

local FrameUtil = {}
package.loaded["org.allbinary.math.FrameUtil"] = FrameUtil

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
local AngleFactory = java_lazy("org.allbinary.math.AngleFactory")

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

-- class table FrameUtil is declared before the requires
FrameUtil.__index = FrameUtil
FrameUtil.className = "FrameUtil"
FrameUtil.javaClassName = "org.allbinary.math.FrameUtil"


function FrameUtil.getInstance()
        return FrameUtil.instance_f
end


function FrameUtil._jinit(self)
    return self
end

function FrameUtil.new(...)
    local self = setmetatable({}, FrameUtil)
    FrameUtil._jinit(self, ...)
    return self
end


function FrameUtil:getFrameForAngle(angle, angleIncrement)
        return java_idiv(self:adjustAngleToFrameAngle(angle), angleIncrement)
end


function FrameUtil:getFrameAngle(frame, angleIncrement)
        local frameAngle = angleIncrement * frame - 90
        return self:adjustAngleToFrameAngle(frameAngle)
end


function FrameUtil:adjustAngleToFrameAngle(currentAngle)
        local angleFactory = AngleFactory.getInstance()
        if currentAngle > 359 then
            currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE)
            while currentAngle > 359 do
                currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE)
            end
        end
        if currentAngle < 0 then
            currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE)
            while currentAngle < 0 do
                currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE)
            end
        end
        return currentAngle
end

FrameUtil.instance_f = FrameUtil.new()

return FrameUtil

