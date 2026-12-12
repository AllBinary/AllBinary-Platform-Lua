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
-- package org.allbinary.game.input.motion.action

local NoCompleteMotionGestureInputEventListener = {}
package.loaded["org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener"] = NoCompleteMotionGestureInputEventListener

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

local CompleteMotionGestureInputEvent = java_lazy("org.allbinary.game.input.CompleteMotionGestureInputEvent")
local CompleteMotionGestureInputEventListenerInterface = java_lazy("org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface")
local ForcedLogUtil = java_lazy("org.allbinary.logic.communication.log.ForcedLogUtil")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local EventStrings = java_lazy("org.allbinary.logic.util.event.EventStrings")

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

-- class table NoCompleteMotionGestureInputEventListener is declared before the requires
NoCompleteMotionGestureInputEventListener.__index = NoCompleteMotionGestureInputEventListener
NoCompleteMotionGestureInputEventListener.className = "NoCompleteMotionGestureInputEventListener"
NoCompleteMotionGestureInputEventListener.javaClassName = "org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener"
NoCompleteMotionGestureInputEventListener.java_implements = " CompleteMotionGestureInputEventListenerInterface "
NoCompleteMotionGestureInputEventListener.java_interfaces = function() return {CompleteMotionGestureInputEventListenerInterface} end


function NoCompleteMotionGestureInputEventListener._jinit(self)
    return self
end

function NoCompleteMotionGestureInputEventListener.new(...)
    local self = setmetatable({}, NoCompleteMotionGestureInputEventListener)
    NoCompleteMotionGestureInputEventListener._jinit(self, ...)
    return self
end


function NoCompleteMotionGestureInputEventListener:onEvent(eventObject)
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
end


function NoCompleteMotionGestureInputEventListener:onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent)
end


function NoCompleteMotionGestureInputEventListener.getInstance()
        return NoCompleteMotionGestureInputEventListener.instance_f
end

NoCompleteMotionGestureInputEventListener.instance_f = NoCompleteMotionGestureInputEventListener.new()

return NoCompleteMotionGestureInputEventListener

