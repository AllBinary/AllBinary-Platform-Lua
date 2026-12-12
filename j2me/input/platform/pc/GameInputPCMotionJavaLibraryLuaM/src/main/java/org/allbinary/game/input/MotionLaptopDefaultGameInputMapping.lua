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
-- package org.allbinary.game.input

local MotionLaptopDefaultGameInputMapping = {}
package.loaded["org.allbinary.game.input.MotionLaptopDefaultGameInputMapping"] = MotionLaptopDefaultGameInputMapping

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

local GamePersistanceStrings = java_lazy("org.allbinary.game.configuration.persistance.GamePersistanceStrings")
local InputToGameKeyMapping = java_lazy("org.allbinary.game.input.mapping.InputToGameKeyMapping")
local PersistentInputMapping = require("org.allbinary.game.input.mapping.PersistentInputMapping")
local BasicTouchInputFactory = java_lazy("org.allbinary.input.motion.button.BasicTouchInputFactory")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local GameKeyFactory = java_lazy("org.allbinary.game.input.GameKeyFactory")
local PCKeyFactory = java_lazy("org.allbinary.game.input.PCKeyFactory")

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

-- class table MotionLaptopDefaultGameInputMapping is declared before the requires
MotionLaptopDefaultGameInputMapping.__index = MotionLaptopDefaultGameInputMapping
MotionLaptopDefaultGameInputMapping.className = "MotionLaptopDefaultGameInputMapping"
MotionLaptopDefaultGameInputMapping.javaClassName = "org.allbinary.game.input.MotionLaptopDefaultGameInputMapping"
setmetatable(MotionLaptopDefaultGameInputMapping, {__index = PersistentInputMapping})


function MotionLaptopDefaultGameInputMapping._jinit(self)
    java_super_init(PersistentInputMapping, self, GamePersistanceStrings.getInstance().DEFAULT_INPUT_MAPPING_RECORD_ID)
        -- super(...) made self above
        local pcKeyFactory = PCKeyFactory.getInstance()
        local inputToGameKeyMapping = self:getInputMapping()
        local gameKeyFactory = GameKeyFactory.getInstance()
        local touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        local basicTouchInputFactory = BasicTouchInputFactory.getInstance()
        inputToGameKeyMapping:add(gameKeyFactory.FIRE, pcKeyFactory.ENTER)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM1, pcKeyFactory.FOUR)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM1, pcKeyFactory._P)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM1, pcKeyFactory.p)
        inputToGameKeyMapping:add(gameKeyFactory.UP, pcKeyFactory.DPAD_UP)
        inputToGameKeyMapping:add(gameKeyFactory.DOWN, pcKeyFactory.DPAD_DOWN)
        inputToGameKeyMapping:add(gameKeyFactory.LEFT, pcKeyFactory.DPAD_LEFT)
        inputToGameKeyMapping:add(gameKeyFactory.RIGHT, pcKeyFactory.DPAD_RIGHT)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM7, pcKeyFactory._Y)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM9, pcKeyFactory._I)
        inputToGameKeyMapping:add(gameKeyFactory.UP, pcKeyFactory._U)
        inputToGameKeyMapping:add(gameKeyFactory.LEFT, pcKeyFactory._H)
        inputToGameKeyMapping:add(gameKeyFactory.RIGHT, pcKeyFactory._J)
        inputToGameKeyMapping:add(gameKeyFactory.DOWN, pcKeyFactory._N)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM5, pcKeyFactory._M)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM7, pcKeyFactory.y)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM9, pcKeyFactory.i)
        inputToGameKeyMapping:add(gameKeyFactory.UP, pcKeyFactory.u)
        inputToGameKeyMapping:add(gameKeyFactory.LEFT, pcKeyFactory.h)
        inputToGameKeyMapping:add(gameKeyFactory.RIGHT, pcKeyFactory.j)
        inputToGameKeyMapping:add(gameKeyFactory.DOWN, pcKeyFactory.n)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM5, pcKeyFactory.m)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM7, pcKeyFactory._Q)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM9, pcKeyFactory._E)
        inputToGameKeyMapping:add(gameKeyFactory.UP, pcKeyFactory._W)
        inputToGameKeyMapping:add(gameKeyFactory.LEFT, pcKeyFactory._A)
        inputToGameKeyMapping:add(gameKeyFactory.RIGHT, pcKeyFactory._D)
        inputToGameKeyMapping:add(gameKeyFactory.DOWN, pcKeyFactory._S)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM5, pcKeyFactory._X)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM7, pcKeyFactory.q)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM9, pcKeyFactory.e)
        inputToGameKeyMapping:add(gameKeyFactory.UP, pcKeyFactory.w)
        inputToGameKeyMapping:add(gameKeyFactory.LEFT, pcKeyFactory.a)
        inputToGameKeyMapping:add(gameKeyFactory.RIGHT, pcKeyFactory.d)
        inputToGameKeyMapping:add(gameKeyFactory.DOWN, pcKeyFactory.s)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM5, pcKeyFactory.x)
        inputToGameKeyMapping:add(gameKeyFactory.UP, touchMotionGestureFactory.UP)
        inputToGameKeyMapping:add(gameKeyFactory.DOWN, touchMotionGestureFactory.DOWN)
        inputToGameKeyMapping:add(gameKeyFactory.LEFT, touchMotionGestureFactory.LEFT)
        inputToGameKeyMapping:add(gameKeyFactory.RIGHT, touchMotionGestureFactory.RIGHT)
        inputToGameKeyMapping:add(gameKeyFactory.UP, basicTouchInputFactory.UP)
        inputToGameKeyMapping:add(gameKeyFactory.LEFT, basicTouchInputFactory.LEFT)
        inputToGameKeyMapping:add(gameKeyFactory.RIGHT, basicTouchInputFactory.RIGHT)
        inputToGameKeyMapping:add(gameKeyFactory.DOWN, basicTouchInputFactory.DOWN)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM0, basicTouchInputFactory.SPECIAL_BUTTON_FIVE)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM7, basicTouchInputFactory.SPECIAL_BUTTON_FOUR)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM9, basicTouchInputFactory.SPECIAL_BUTTON_THREE)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM1, basicTouchInputFactory.SPECIAL_BUTTON_TWO)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM3, basicTouchInputFactory.SPECIAL_BUTTON_ONE)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM2, basicTouchInputFactory.SPECIAL_BUTTON_SIX)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM3, pcKeyFactory.THREE)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM0, pcKeyFactory.ZERO)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM0, pcKeyFactory.ONE)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_NUM0, pcKeyFactory.SPACE)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_POUND, pcKeyFactory.DEL)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_POUND, pcKeyFactory.TWO)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_STAR, pcKeyFactory.ESCAPE)
        inputToGameKeyMapping:add(gameKeyFactory.KEY_STAR, pcKeyFactory.STAR)
        inputToGameKeyMapping:add(gameKeyFactory.LEVEL_DOWN, pcKeyFactory.COMMA)
        inputToGameKeyMapping:add(gameKeyFactory.LEVEL_UP, pcKeyFactory.PERIOD)
    return self
end

function MotionLaptopDefaultGameInputMapping.new(...)
    local self = setmetatable({}, MotionLaptopDefaultGameInputMapping)
    MotionLaptopDefaultGameInputMapping._jinit(self, ...)
    return self
end

return MotionLaptopDefaultGameInputMapping

