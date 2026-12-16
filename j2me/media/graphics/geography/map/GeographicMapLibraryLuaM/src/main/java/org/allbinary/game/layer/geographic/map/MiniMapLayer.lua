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
-- package org.allbinary.game.layer.geographic.map

local MiniMapLayer = {}
package.loaded["org.allbinary.game.layer.geographic.map.MiniMapLayer"] = MiniMapLayer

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
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local ForcedLogUtil = java_lazy("org.allbinary.logic.communication.log.ForcedLogUtil")
local CircleFilledAnimation = java_lazy("org.allbinary.animation.vector.CircleFilledAnimation")
local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local ColorCompositeInterface = java_lazy("org.allbinary.graphics.color.ColorCompositeInterface")
local AllBinaryLayer = require("org.allbinary.layer.AllBinaryLayer")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local EventStrings = java_lazy("org.allbinary.logic.util.event.EventStrings")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local BasicGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCellPositionEvent = java_lazy("org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent")
local GeographicMapCellPositionEventHandler = java_lazy("org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler")
local GeographicMapCellPositionEventListenerInterface = java_lazy("org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface")
local ViewPositionBase = java_lazy("org.allbinary.view.ViewPositionBase")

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

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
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

-- class table MiniMapLayer is declared before the requires
MiniMapLayer.__index = MiniMapLayer
MiniMapLayer.className = "MiniMapLayer"
MiniMapLayer.javaClassName = "org.allbinary.game.layer.geographic.map.MiniMapLayer"
setmetatable(MiniMapLayer, {__index = AllBinaryLayer})
MiniMapLayer.java_implements = " GeographicMapCellPositionEventListenerInterface "
MiniMapLayer.java_interfaces = function() return {GeographicMapCellPositionEventListenerInterface} end

function MiniMapLayer:_init_fields()
    if self.allBinaryTiledLayer == nil then self.allBinaryTiledLayer = nil end
    if self.geographicMapCellPositionFactory_pMiniMapLayer == nil then self.geographicMapCellPositionFactory_pMiniMapLayer = nil end
    if self.list_pMiniMapLayer == nil then self.list_pMiniMapLayer = nil end
    if self.basicColorList_pMiniMapLayer == nil then self.basicColorList_pMiniMapLayer = nil end
    if self.positionList_pMiniMapLayer == nil then self.positionList_pMiniMapLayer = nil end
    if self.animationInterface_pMiniMapLayer == nil then self.animationInterface_pMiniMapLayer = nil end
end


function MiniMapLayer._jinit(self, geographicMapInterface, viewPosition)
    java_super_init(AllBinaryLayer, self, StringUtil.getInstance().EMPTY_STRING, Rectangle.new(PointFactory.getInstance():createXY(0, viewPosition:getY()), geographicMapInterface:getAllBinaryTiledLayer():getWidth(), geographicMapInterface:getAllBinaryTiledLayer():getHeight()), viewPosition)
    MiniMapLayer._init_fields(self)
        -- super(...) made self above
        self.allBinaryTiledLayer = geographicMapInterface:getAllBinaryTiledLayer()
        self.geographicMapCellPositionFactory_pMiniMapLayer = geographicMapInterface:getGeographicMapCellPositionFactory()
        self.animationInterface_pMiniMapLayer = CircleFilledAnimation.new(self.allBinaryTiledLayer:getCellWidth(), self.allBinaryTiledLayer:getCellHeight(), BasicColorFactory.getInstance().WHITE)
        self.list_pMiniMapLayer = BasicArrayListD.new()
        self.basicColorList_pMiniMapLayer = BasicArrayListD.new()
        self.positionList_pMiniMapLayer = BasicArrayListD.new()
        GeographicMapCellPositionEventHandler.getInstance():addListener(self)
        self:init()
    return self
end

function MiniMapLayer.new(...)
    local self = setmetatable({}, MiniMapLayer)
    MiniMapLayer._jinit(self, ...)
    return self
end


-- throws Exception
function MiniMapLayer:init()
        self.allBinaryTiledLayer:setPosition(self.x, self.y, self.z)
end
java_overload(MiniMapLayer, "init", 0, nil, "")


function MiniMapLayer:onEvent(eventObject)
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
end
java_overload(MiniMapLayer, "onEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryEventObject")) end, "ClassOrInterfaceType:AllBinaryEventObject")


-- throws Exception
function MiniMapLayer:onRemoveGeographicMapCellPositionEvent(geographicMapCellPositionEvent)
        local colorCompositeInterface = geographicMapCellPositionEvent:getSource()
        local index = self.list_pMiniMapLayer:indexOf(colorCompositeInterface)
        if index >= 0 then
            self.list_pMiniMapLayer:removeAt(index)
            self.basicColorList_pMiniMapLayer:removeAt(index)
            self.positionList_pMiniMapLayer:removeAt(index)
        end
end
java_overload(MiniMapLayer, "onRemoveGeographicMapCellPositionEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GeographicMapCellPositionEvent")) end, "ClassOrInterfaceType:GeographicMapCellPositionEvent")


-- throws Exception
function MiniMapLayer:onGeographicMapCellPositionEvent(geographicMapCellPositionEvent)
        local colorCompositeInterface = geographicMapCellPositionEvent:getSource()
        local layerIndex = -1
        local size = self.list_pMiniMapLayer:size()
        local nextColorCompositeInterface = nil
        for index = 0, size - 1 do
            nextColorCompositeInterface = self.list_pMiniMapLayer:get(index)
            if rawequal(nextColorCompositeInterface, colorCompositeInterface) then
                layerIndex = index
                break
            end
        end
        local geographicMapCellPosition = self.geographicMapCellPositionFactory_pMiniMapLayer:getInstance(geographicMapCellPositionEvent:getGeographicMapCellPosition())
        local point = geographicMapCellPosition:getPoint()
        if rawequal(layerIndex, -1) then
            self.list_pMiniMapLayer:add(colorCompositeInterface)
            local basicColor = colorCompositeInterface:getBasicColorP()
            self.basicColorList_pMiniMapLayer:add(basicColor)
            self.positionList_pMiniMapLayer:add(point)
            layerIndex = self.basicColorList_pMiniMapLayer:size() - 1
        else
            self.positionList_pMiniMapLayer:set(layerIndex, point)
        end
end
java_overload(MiniMapLayer, "onGeographicMapCellPositionEvent", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GeographicMapCellPositionEvent")) end, "ClassOrInterfaceType:GeographicMapCellPositionEvent")


function MiniMapLayer:paintDots(graphics)
        local localPositionList = self.positionList_pMiniMapLayer
        local localBasicColorList = self.basicColorList_pMiniMapLayer
        local length = localPositionList:size()
        local point = nil
        local basicColor = nil
        do
            local index = length
            while (function() index = index - 1 return index end)() >= 0 do
            point = localPositionList:get(index)
            basicColor = localBasicColorList:get(index)
            graphics:setColor(require("allbinary_java").number_value(basicColor, "intValue"))
            self.animationInterface_pMiniMapLayer:setBasicColorP(basicColor)
            self.animationInterface_pMiniMapLayer:paintXY(graphics, point:getX() + self.x, point:getY() + self.y)
            end
        end
end
java_overload(MiniMapLayer, "paintDots", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function MiniMapLayer:paint(graphics)
        self.allBinaryTiledLayer:paint(graphics)
        self:paintDots(graphics)
end
java_overload(MiniMapLayer, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")

return MiniMapLayer

