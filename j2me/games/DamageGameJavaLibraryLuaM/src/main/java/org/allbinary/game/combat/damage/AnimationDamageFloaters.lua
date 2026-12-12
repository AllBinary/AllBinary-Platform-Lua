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
-- package org.allbinary.game.combat.damage

local AnimationDamageFloaters = {}
package.loaded["org.allbinary.game.combat.damage.AnimationDamageFloaters"] = AnimationDamageFloaters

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local CanvasStrings = java_lazy("org.allbinary.graphics.displayable.CanvasStrings")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CircularIndexUtil = java_lazy("org.allbinary.util.CircularIndexUtil")
local ViewPosition = java_lazy("org.allbinary.view.ViewPosition")
local ViewPositionBase = java_lazy("org.allbinary.view.ViewPositionBase")
local DamageFloaters = require("org.allbinary.game.combat.damage.DamageFloaters")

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

-- class table AnimationDamageFloaters is declared before the requires
AnimationDamageFloaters.__index = AnimationDamageFloaters
AnimationDamageFloaters.className = "AnimationDamageFloaters"
AnimationDamageFloaters.javaClassName = "org.allbinary.game.combat.damage.AnimationDamageFloaters"
setmetatable(AnimationDamageFloaters, {__index = DamageFloaters})

function AnimationDamageFloaters:_init_fields()
    self.logUtil = LogUtil.getInstance()
    if self.layerInterface == nil then self.layerInterface = nil end
    if self.animationInterfaceArray == nil then self.animationInterfaceArray = nil end
    if self.circularIndexUtil == nil then self.circularIndexUtil = nil end
    if self.dx == nil then self.dx = 0 end
    if self.dy == nil then self.dy = 0 end
end


function AnimationDamageFloaters._jinit(self, layerInterface, animationInterfaceArray, dx, dy)
    java_super_init(DamageFloaters, self)
    AnimationDamageFloaters._init_fields(self)
        self.animationInterfaceArray = animationInterfaceArray
        for index = (self.animationInterfaceArray.n or #self.animationInterfaceArray) - 1, 0, -1 do
            self.animationInterfaceArray[index + 1]:setFrame(self.animationInterfaceArray[index + 1]:getSize() - 1)
        end
        self.layerInterface = layerInterface
        self.circularIndexUtil = CircularIndexUtil.createInstance((self.animationInterfaceArray.n or #self.animationInterfaceArray))
        self.dx = dx
        self.dy = dy
    return self
end

function AnimationDamageFloaters.new(...)
    local self = setmetatable({}, AnimationDamageFloaters)
    AnimationDamageFloaters._jinit(self, ...)
    return self
end


function AnimationDamageFloaters:add(damage)
        local i = self.circularIndexUtil:getIndex()
        self.animationInterfaceArray[i + 1]:setFrame(0)
        self.circularIndexUtil:next()
end
java_overload(AnimationDamageFloaters, "add", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function AnimationDamageFloaters:paint(graphics)
        local try_ok, try_error, try_value = pcall(function()
            local viewPosition = self.layerInterface:getViewPosition()
            local x = viewPosition:getX()
            local y = viewPosition:getY()
            for index = 0, (self.animationInterfaceArray.n or #self.animationInterfaceArray) - 1 do
                local animationInterface = self.animationInterfaceArray[index + 1]
                if animationInterface:getFrame() < animationInterface:getAnimationSize() - 1 then
                    local delta = animationInterface:getFrame() * 20
                    animationInterface:paintXY(graphics, x + self.dx, y - delta + self.dy)
                    animationInterface:nextFrame()
                end
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            local commonStrings = CommonStrings.getInstance()
            local canvasStrings = CanvasStrings.getInstance()
            self.logUtil:put(commonStrings.EXCEPTION, self, canvasStrings.PAINT, e)
        end
end
java_overload(AnimationDamageFloaters, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")

return AnimationDamageFloaters

