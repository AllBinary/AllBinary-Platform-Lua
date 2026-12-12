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
-- package org.allbinary.animation.compound

local SimultaneousCompoundRotationAnimation = {}
package.loaded["org.allbinary.animation.compound.SimultaneousCompoundRotationAnimation"] = SimultaneousCompoundRotationAnimation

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

local GL = java_lazy("javax.microedition.khronos.opengles.GL")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local RotationAnimation = require("org.allbinary.animation.RotationAnimation")
local Direction = java_lazy("org.allbinary.direction.Direction")
local PrimitiveIntUtil = java_lazy("org.allbinary.logic.math.PrimitiveIntUtil")
local Angle = java_lazy("org.allbinary.math.Angle")
local AngleFactory = java_lazy("org.allbinary.math.AngleFactory")
local AngleInfo = java_lazy("org.allbinary.math.AngleInfo")
local CircularIndexUtil = java_lazy("org.allbinary.util.CircularIndexUtil")

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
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

-- class table SimultaneousCompoundRotationAnimation is declared before the requires
SimultaneousCompoundRotationAnimation.__index = SimultaneousCompoundRotationAnimation
SimultaneousCompoundRotationAnimation.className = "SimultaneousCompoundRotationAnimation"
SimultaneousCompoundRotationAnimation.javaClassName = "org.allbinary.animation.compound.SimultaneousCompoundRotationAnimation"
setmetatable(SimultaneousCompoundRotationAnimation, {__index = RotationAnimation})

function SimultaneousCompoundRotationAnimation:_init_fields()
    if self.animationInterfaceArray == nil then self.animationInterfaceArray = nil end
end


function SimultaneousCompoundRotationAnimation._jinit(self, animationInterfaceArray, animationBehavior)
    java_super_init(RotationAnimation, self, AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
    SimultaneousCompoundRotationAnimation._init_fields(self)
        -- super(...) made self above
        self.animationInterfaceArray = animationInterfaceArray
    return self
end

function SimultaneousCompoundRotationAnimation.new(...)
    local self = setmetatable({}, SimultaneousCompoundRotationAnimation)
    SimultaneousCompoundRotationAnimation._jinit(self, ...)
    return self
end


function SimultaneousCompoundRotationAnimation:setFrame(frameIndex)
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:setFrame(frameIndex)
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "setFrame", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function SimultaneousCompoundRotationAnimation:getFrame()
        return self.animationInterfaceArray[1]:getFrame()
end
java_overload(SimultaneousCompoundRotationAnimation, "getFrame", 0, nil, "")


-- throws Exception
function SimultaneousCompoundRotationAnimation:getAnimationSize()
        return self.animationInterfaceArray[1]:getAnimationSize()
end
java_overload(SimultaneousCompoundRotationAnimation, "getAnimationSize", 0, nil, "")


function SimultaneousCompoundRotationAnimation:getSize()
        return self.animationInterfaceArray[1]:getSize()
end
java_overload(SimultaneousCompoundRotationAnimation, "getSize", 0, nil, "")


function SimultaneousCompoundRotationAnimation:previousFrame()
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:previousFrame()
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "previousFrame", 0, nil, "")


-- throws Exception
function SimultaneousCompoundRotationAnimation:nextFrame()
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:nextFrame()
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "nextFrame", 0, nil, "")


function SimultaneousCompoundRotationAnimation:previousRotation()
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:previousRotation()
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "previousRotation", 0, nil, "")


function SimultaneousCompoundRotationAnimation:nextRotation()
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:nextRotation()
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "nextRotation", 0, nil, "")


function SimultaneousCompoundRotationAnimation:setSequence(sequence)
end
java_overload(SimultaneousCompoundRotationAnimation, "setSequence", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) end, "ArrayType:[INT:")


function SimultaneousCompoundRotationAnimation:getSequence()
        return PrimitiveIntUtil.getArrayInstance()
end
java_overload(SimultaneousCompoundRotationAnimation, "getSequence", 0, nil, "")


function SimultaneousCompoundRotationAnimation:paintXY(graphics, x, y)
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:paintXY(graphics, x, y)
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "paintXY", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")


function SimultaneousCompoundRotationAnimation:paintThreedXYZ(graphics, x, y, z)
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:paintThreedXYZ(graphics, x, y, z)
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "paintThreedXYZ", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:,INT:")


function SimultaneousCompoundRotationAnimation:setFrameByDirection(direction)
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:setFrameByDirection(direction)
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "setFrameByDirection", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Direction")) end, "ClassOrInterfaceType:Direction")


function SimultaneousCompoundRotationAnimation:setFrameToAngle(angle)
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:setFrameToAngle(angle)
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "setFrameToAngle", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Angle")) end, "ClassOrInterfaceType:Angle")


function SimultaneousCompoundRotationAnimation:adjustFrameToAngle(newAngle)
        self:adjustFrame(newAngle:getValue())
end
java_overload(SimultaneousCompoundRotationAnimation, "adjustFrameToAngle", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Angle")) end, "ClassOrInterfaceType:Angle")


function SimultaneousCompoundRotationAnimation:adjustFrame(angle)
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:adjustFrame(angle)
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "adjustFrame", 1, function(java_a1) return true and type(java_a1) == "number" end, "SHORT:")


function SimultaneousCompoundRotationAnimation:getAngleInfoP()
        return self.animationInterfaceArray[1]:getAngleInfoP()
end
java_overload(SimultaneousCompoundRotationAnimation, "getAngleInfoP", 0, nil, "")


function SimultaneousCompoundRotationAnimation:getAnimationInterfaceArray()
        return self.animationInterfaceArray
end
java_overload(SimultaneousCompoundRotationAnimation, "getAnimationInterfaceArray", 0, nil, "")


function SimultaneousCompoundRotationAnimation:setAnimationInterfaceArray(animationInterfaceArray)
        self.animationInterfaceArray = animationInterfaceArray
end
java_overload(SimultaneousCompoundRotationAnimation, "setAnimationInterfaceArray", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:RotationAnimation")


-- throws Exception
function SimultaneousCompoundRotationAnimation:set(gl)
        do
            local index = (self.animationInterfaceArray.n or #self.animationInterfaceArray)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray[index + 1]:set(gl)
            end
        end
end
java_overload(SimultaneousCompoundRotationAnimation, "set", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GL")) end, "ClassOrInterfaceType:GL")

return SimultaneousCompoundRotationAnimation

