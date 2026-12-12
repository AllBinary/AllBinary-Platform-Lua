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
-- package org.allbinary.game.combat.weapon

local WeaponProperties = {}
package.loaded["org.allbinary.game.combat.weapon.WeaponProperties"] = WeaponProperties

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

local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local BasicDecimal = java_lazy("org.allbinary.logic.math.BasicDecimal")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local SimpleWeaponProperties = require("org.allbinary.game.combat.weapon.SimpleWeaponProperties")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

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

-- class table WeaponProperties is declared before the requires
WeaponProperties.__index = WeaponProperties
WeaponProperties.className = "WeaponProperties"
WeaponProperties.javaClassName = "org.allbinary.game.combat.weapon.WeaponProperties"
setmetatable(WeaponProperties, {__index = SimpleWeaponProperties})

function WeaponProperties:_init_fields()
    if self.reloadTime == nil then self.reloadTime = 0 end
    if self.targetingTime == nil then self.targetingTime = 0 end
    self.speed = BasicDecimal.ZERO_BIGDECIMAL
    self.MAX = 10240
    self.ZERO = 0
end


function WeaponProperties._jinit(self, reloadTime, targetingTime, speed, damage, dissipation)
    java_super_init(SimpleWeaponProperties, self)
    WeaponProperties._init_fields(self)
        if speed < self.MAX and not rawequal(speed, 0) and not (WeaponProperties.messageSent) then
            local MESSAGE = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: "
            local commonStrings = CommonStrings.getInstance()
            PreLogUtil.put(tostring(StringMaker.new():append(MESSAGE):appendlong(speed)), self, commonStrings.CONSTRUCTOR)
            WeaponProperties.messageSent = true
        end
        self:setReloadTime(reloadTime)
        self:setTargetingTime(targetingTime)
        self:setDamage(damage)
        self:setDissipation(dissipation)
        self:setSpeed(BasicDecimal.new(speed))
        if not rawequal(dissipation, self.ZERO) then
            local unscaledDamage = self.speed:getUnscaled() * damage
            local scaledDissipation = dissipation * self.speed:getScaledFactorValue()
            local value = (java_idiv(unscaledDamage, scaledDissipation))
            self:setRange(java_idiv((value * 9), 10))
        end
    return self
end

function WeaponProperties.new(...)
    local self = setmetatable({}, WeaponProperties)
    WeaponProperties._jinit(self, ...)
    return self
end


function WeaponProperties:setReloadTime(reloadTime)
        self.reloadTime = reloadTime
end
java_overload(WeaponProperties, "setReloadTime", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function WeaponProperties:getReloadTime()
        return self.reloadTime
end
java_overload(WeaponProperties, "getReloadTime", 0, nil, "")


function WeaponProperties:setTargetingTime(targetingTime)
        self.targetingTime = targetingTime
end
java_overload(WeaponProperties, "setTargetingTime", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function WeaponProperties:getTargetingTime()
        return self.targetingTime
end
java_overload(WeaponProperties, "getTargetingTime", 0, nil, "")


function WeaponProperties:getSpeed()
        return self.speed
end
java_overload(WeaponProperties, "getSpeed", 0, nil, "")


function WeaponProperties:setSpeed(speed)
        self.speed = speed
end
java_overload(WeaponProperties, "setSpeed", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicDecimal")) end, "ClassOrInterfaceType:BasicDecimal")


function WeaponProperties:getDamageI(range)
        return self:getDamage() - ((self:getDissipation() * range) / self.speed:getScaled())
end
java_overload(WeaponProperties, "getDamageI", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function WeaponProperties:toStringArray()
        local index = 0
        local stringArray = java_new_array(nil, 3)
        local stringBuffer = StringMaker.new()
        stringArray[(function() local value = index index = value + 1 return value end)() + 1] = tostring(stringBuffer:append(WeaponProperties.DAMAGE):appendint(java_int(self:getDamage())))
        stringBuffer:delete(0, stringBuffer:length())
        stringArray[(function() local value = index index = value + 1 return value end)() + 1] = tostring(stringBuffer:append(WeaponProperties.RANGE):appendint(java_int(self:getRange())))
        stringBuffer:delete(0, stringBuffer:length())
        stringArray[(function() local value = index index = value + 1 return value end)() + 1] = tostring(stringBuffer:append(WeaponProperties.RELOAD):appendlong(self:getReloadTime()))
        return stringArray
end
java_overload(WeaponProperties, "toStringArray", 0, nil, "")


function WeaponProperties:toString()
        local stringBuffer = StringMaker.new()
        stringBuffer:append(WeaponProperties.DAMAGE):appendint(java_int(self:getDamage()))
        stringBuffer:append(CommonSeps.getInstance().SPACE)
        stringBuffer:append(WeaponProperties.RANGE):appendint(java_int(self:getRange()))
        stringBuffer:append(CommonSeps.getInstance().SPACE)
        stringBuffer:append(WeaponProperties.RELOAD):appendlong(self:getReloadTime())
        return tostring(stringBuffer)
end
java_overload(WeaponProperties, "toString", 0, nil, "")
WeaponProperties.__tostring = function(self) return self:toString() end

WeaponProperties.NULL_WEAPON_PROPERTIES = WeaponProperties.new(0, 0, 0, 0, ((java_int(0) + 0x8000 & 0xFFFF) - 0x8000))
WeaponProperties.messageSent = false
WeaponProperties.DAMAGE = "Damage: "
WeaponProperties.RANGE = "Range: "
WeaponProperties.RELOAD = "Reload: "

return WeaponProperties

