-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2003 AllBinary 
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
-- package org.allbinary.game.layer

local UpgradableRTSLayerHudPaintable = {}
package.loaded["org.allbinary.game.layer.UpgradableRTSLayerHudPaintable"] = UpgradableRTSLayerHudPaintable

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

local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
local CharArrayFactory = java_lazy("org.allbinary.logic.java.character.CharArrayFactory")
local DisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.DisplayInfoSingleton")
local MyFontProcessor = java_lazy("org.allbinary.graphics.font.MyFontProcessor")
local CommonButtons = java_lazy("org.allbinary.input.motion.button.CommonButtons")
local SelectionHudPaintable = require("org.allbinary.game.layer.SelectionHudPaintable")
local RTSLayer = java_lazy("org.allbinary.game.layer.RTSLayer")
local RTSLayerCompositePaintable = java_lazy("org.allbinary.game.layer.RTSLayerCompositePaintable")
local UpgradableWideRTSLayerPaintable = java_lazy("org.allbinary.game.layer.UpgradableWideRTSLayerPaintable")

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

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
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

-- class table UpgradableRTSLayerHudPaintable is declared before the requires
UpgradableRTSLayerHudPaintable.__index = UpgradableRTSLayerHudPaintable
UpgradableRTSLayerHudPaintable.className = "UpgradableRTSLayerHudPaintable"
UpgradableRTSLayerHudPaintable.javaClassName = "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable"
setmetatable(UpgradableRTSLayerHudPaintable, {__index = SelectionHudPaintable})

function UpgradableRTSLayerHudPaintable:_init_fields()
    self.PERCENT = "%"
    self.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
    if self.costY == nil then self.costY = 0 end
    if self.costY1 == nil then self.costY1 = 0 end
    if self.percentCompleteX2 == nil then self.percentCompleteX2 = 0 end
    if self.rtsLayerCompositePaintableLateInit == nil then self.rtsLayerCompositePaintableLateInit = nil end
    if self.charHeight == nil then self.charHeight = 0 end
    if self.charWidth == nil then self.charWidth = 0 end
    if self.percentComplete == nil then self.percentComplete = 0 end
    if self.percentCompleteX == nil then self.percentCompleteX = 0 end
    self.percentCompleteArray = CharArrayFactory.getInstance():getZeroCharArray()
    if self.currentTotalDigits == nil then self.currentTotalDigits = 0 end
end


function UpgradableRTSLayerHudPaintable.getInstance()
        return UpgradableRTSLayerHudPaintable.instance_f
end


function UpgradableRTSLayerHudPaintable._jinit(self)
    java_super_init(SelectionHudPaintable, self)
    UpgradableRTSLayerHudPaintable._init_fields(self)
    return self
end

function UpgradableRTSLayerHudPaintable.new(...)
    local self = setmetatable({}, UpgradableRTSLayerHudPaintable)
    UpgradableRTSLayerHudPaintable._jinit(self, ...)
    return self
end


function UpgradableRTSLayerHudPaintable:updateMeasurement(graphics)
        java_super(SelectionHudPaintable, "updateMeasurement", 1)(self, graphics)
        local font = graphics:getFont()
        self.charHeight = font:getHeight()
        self.charWidth = MyFontProcessor.defaultCharWidth(font)
end
java_overload(UpgradableRTSLayerHudPaintable, "updateMeasurement", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function UpgradableRTSLayerHudPaintable:update()
        java_super(SelectionHudPaintable, "update", 0)(self)
        local commonButtons = CommonButtons.getInstance()
        self.costY = (self.y + commonButtons.STANDARD_BUTTON_SIZE)
        self.costY1 = (self.y + commonButtons.STANDARD_BUTTON_SIZE - self.charHeight)
        self.percentCompleteX2 = self.imageX + commonButtons.STANDARD_BUTTON_SIZE - self.charWidth
        local displayInfoSingleton = DisplayInfoSingleton.getInstance()
        if displayInfoSingleton:getLastWidth() > 320 then
            self.rtsLayerCompositePaintableLateInit = UpgradableWideRTSLayerPaintable.new(self)
        else
            self.rtsLayerCompositePaintableLateInit = RTSLayerCompositePaintable.new(self)
        end
end
java_overload(UpgradableRTSLayerHudPaintable, "update", 0, nil, "")


function UpgradableRTSLayerHudPaintable:updateSelectionInfo()
        local rtsLayer = self:getRtsLayer()
        self.rtsLayerCompositePaintableLateInit:update(rtsLayer)
        self:setAnimationInterface(rtsLayer:getVerticleBuildAnimationInterface())
        self:setName(rtsLayer:getName())
end
java_overload(UpgradableRTSLayerHudPaintable, "updateSelectionInfo", 0, nil, "")


function UpgradableRTSLayerHudPaintable:updateInfo()
        local rtsLayer = self:getRtsLayer()
        self.percentComplete = rtsLayer:getPercentComplete()
        if self.percentComplete < 10 then
            self.percentCompleteX = 32
        elseif self.percentComplete < 100 then
            self.percentCompleteX = 24
        else
            self.percentCompleteX = 16
        end
        self.percentCompleteArray = self:getPrimitiveLongUtil():getCharArray(self.percentComplete)
        self.currentTotalDigits = self:getPrimitiveLongUtil():getCurrentTotalDigits()
end
java_overload(UpgradableRTSLayerHudPaintable, "updateInfo", 0, nil, "")


function UpgradableRTSLayerHudPaintable:paint(graphics)
        java_super(SelectionHudPaintable, "paint", 1)(self, graphics)
        self.rtsLayerCompositePaintableLateInit:paint(graphics)
        graphics:drawChars(self.percentCompleteArray, 0, self.currentTotalDigits, self.imageX + self.percentCompleteX, self.costY, 0)
        graphics:drawString(self.PERCENT, self.percentCompleteX2, self.costY, 0)
        self:getAnimationInterface():paintXY(graphics, self.imageX, self.y)
end
java_overload(UpgradableRTSLayerHudPaintable, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function UpgradableRTSLayerHudPaintable:setRtsLayer(rtsLayer)
        self.rtsLayer = rtsLayer
end
java_overload(UpgradableRTSLayerHudPaintable, "setRtsLayer", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "RTSLayer")) end, "ClassOrInterfaceType:RTSLayer")


function UpgradableRTSLayerHudPaintable:getRtsLayer()
        return self.rtsLayer
end
java_overload(UpgradableRTSLayerHudPaintable, "getRtsLayer", 0, nil, "")

UpgradableRTSLayerHudPaintable.instance_f = UpgradableRTSLayerHudPaintable.new()

return UpgradableRTSLayerHudPaintable

