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
-- package org.allbinary.game.part.weapon

local BasicWeaponPart = {}
package.loaded["org.allbinary.game.part.weapon.BasicWeaponPart"] = BasicWeaponPart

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
local Animation = java_lazy("org.allbinary.animation.Animation")
local NullAnimationFactory = java_lazy("org.allbinary.animation.NullAnimationFactory")
local WeaponProperties = java_lazy("org.allbinary.game.combat.weapon.WeaponProperties")
local PartInterface = java_lazy("org.allbinary.game.part.PartInterface")
local NoScoreable = java_lazy("org.allbinary.game.score.NoScoreable")
local ScoreableInterface = java_lazy("org.allbinary.game.score.ScoreableInterface")
local RelativeRelationship = java_lazy("org.allbinary.graphics.RelativeRelationship")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local ViewPositionBase = java_lazy("org.allbinary.view.ViewPositionBase")
local SalvoInterface = require("org.allbinary.game.part.weapon.SalvoInterface")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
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

-- class table BasicWeaponPart is declared before the requires
BasicWeaponPart.__index = BasicWeaponPart
BasicWeaponPart.className = "BasicWeaponPart"
BasicWeaponPart.javaClassName = "org.allbinary.game.part.weapon.BasicWeaponPart"
BasicWeaponPart.java_implements = " PartInterface SalvoInterface "
BasicWeaponPart.java_interfaces = function() return {PartInterface, SalvoInterface} end

function BasicWeaponPart:_init_fields()
    self.animationInterface = NullAnimationFactory.getFactoryInstance():getInstance(0)
    self.ownerLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER
    self.weaponProperties = WeaponProperties.NULL_WEAPON_PROPERTIES
    self.scoreableInterface = NoScoreable.getInstance()
    self.relativeRelationship = RelativeRelationship.NULL_RELATIVE_RELATIONSHIP
end


function BasicWeaponPart.createBasicWeaponPart(animationInterface)
        return BasicWeaponPart.new(animationInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER, WeaponProperties.NULL_WEAPON_PROPERTIES, NoScoreable.getInstance(), RelativeRelationship.NULL_RELATIVE_RELATIONSHIP)
end


function BasicWeaponPart._jinit(self, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
    BasicWeaponPart._init_fields(self)
        self:init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        self:setAnimationInterface(animationInterface)
    return self
end

function BasicWeaponPart.new(...)
    local self = setmetatable({}, BasicWeaponPart)
    BasicWeaponPart._jinit(self, ...)
    return self
end


function BasicWeaponPart:init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        self:setOwnerLayerInterface(sourceLayerInterface)
        self:setWeaponProperties(weaponProperties)
        self.scoreableInterface = scoreableInterface
        self.relativeRelationship = relativeRelationship
end


-- throws Exception
function BasicWeaponPart:process(allbinaryLayerManager, angle, otherAngle)
        self:processScore(allbinaryLayerManager, angle, otherAngle, self:getWeaponProperties(), self.scoreableInterface)
end


-- throws Exception
function BasicWeaponPart:processScore(allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface)
        error(require("java.lang.Exception").new(CommonStrings.getInstance().NOT_IMPLEMENTED), 0)
end


function BasicWeaponPart:getOwnerLayerInterface()
        return self.ownerLayerInterface
end


function BasicWeaponPart:setOwnerLayerInterface(ownerLayerInterface)
        self.ownerLayerInterface = ownerLayerInterface
end


function BasicWeaponPart:getAnimationInterface()
        return self.animationInterface
end


function BasicWeaponPart:setAnimationInterface(animationInterface)
        self.animationInterface = animationInterface
end


function BasicWeaponPart:paint(graphics)
        local viewPosition = self:getOwnerLayerInterface():getViewPosition()
        local viewX = viewPosition:getX()
        local viewY = viewPosition:getY()
        self.animationInterface:paintXY(graphics, viewX, viewY)
end


function BasicWeaponPart:paintThreed(graphics)
end


function BasicWeaponPart:getWeaponProperties()
        return self.weaponProperties
end


function BasicWeaponPart:setWeaponProperties(weaponProperties)
        self.weaponProperties = weaponProperties
end

BasicWeaponPart.NULL_BASIC_WEAPON_PART = BasicWeaponPart.createBasicWeaponPart(NullAnimationFactory.getFactoryInstance():getInstance(0))

return BasicWeaponPart

