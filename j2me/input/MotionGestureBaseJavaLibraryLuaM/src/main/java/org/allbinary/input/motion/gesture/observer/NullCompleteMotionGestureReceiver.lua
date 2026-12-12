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
-- package org.allbinary.input.motion.gesture.observer

local NullCompleteMotionGestureReceiver = {}
package.loaded["org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver"] = NullCompleteMotionGestureReceiver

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

local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local CompleteMotionGestureListenerInterface = require("org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface")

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

-- class table NullCompleteMotionGestureReceiver is declared before the requires
NullCompleteMotionGestureReceiver.__index = NullCompleteMotionGestureReceiver
NullCompleteMotionGestureReceiver.className = "NullCompleteMotionGestureReceiver"
NullCompleteMotionGestureReceiver.javaClassName = "org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver"
NullCompleteMotionGestureReceiver.java_implements = " CompleteMotionGestureListenerInterface "
NullCompleteMotionGestureReceiver.java_interfaces = function() return {CompleteMotionGestureListenerInterface} end

function NullCompleteMotionGestureReceiver:_init_fields()
    self.logUtil = LogUtil.getInstance()
end


function NullCompleteMotionGestureReceiver._jinit(self)
    NullCompleteMotionGestureReceiver._init_fields(self)
        local commonStrings = CommonStrings.getInstance()
        self.logUtil:putF("Null Gesture Reciever", self, commonStrings.CONSTRUCTOR)
    return self
end

function NullCompleteMotionGestureReceiver.new(...)
    local self = setmetatable({}, NullCompleteMotionGestureReceiver)
    NullCompleteMotionGestureReceiver._jinit(self, ...)
    return self
end


-- throws Exception
function NullCompleteMotionGestureReceiver:onMotionGestureCompleted(list)
end

return NullCompleteMotionGestureReceiver

