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

local MotionEventCircularPool = {}
package.loaded["org.allbinary.input.motion.gesture.observer.MotionEventCircularPool"] = MotionEventCircularPool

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

local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local AllBinaryEventCircularPool = java_lazy("org.allbinary.logic.util.event.AllBinaryEventCircularPool")
local MotionEventFactory = java_lazy("org.allbinary.input.motion.gesture.observer.MotionEventFactory")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")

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

-- class table MotionEventCircularPool is declared before the requires
MotionEventCircularPool.__index = MotionEventCircularPool
MotionEventCircularPool.className = "MotionEventCircularPool"
MotionEventCircularPool.javaClassName = "org.allbinary.input.motion.gesture.observer.MotionEventCircularPool"

function MotionEventCircularPool:_init_fields()
    self.MIN = TouchMotionGestureFactory.getInstance().LAST_MOTION:getId()
    self.eventPool = AllBinaryEventCircularPool.new((InputFactory.getInstance().MAX - 1) - self.MIN)
end


function MotionEventCircularPool.createPool(id)
        return MotionEventCircularPool.new(id)
end


function MotionEventCircularPool._jinit(self, id)
    MotionEventCircularPool._init_fields(self)
        self.eventPool:initAllBinaryEventCircularPool(MotionEventFactory.new(self.eventPool, id))
    return self
end

function MotionEventCircularPool.new(...)
    local self = setmetatable({}, MotionEventCircularPool)
    MotionEventCircularPool._jinit(self, ...)
    return self
end


-- throws Exception
function MotionEventCircularPool:getInstance(motionGestureInput)
        return self.eventPool:getInstance(motionGestureInput:getId() - self.MIN)
end

return MotionEventCircularPool

