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
-- package org.allbinary.animation.image.sprite

local SpriteIndexedAnimation = {}
package.loaded["org.allbinary.animation.image.sprite.SpriteIndexedAnimation"] = SpriteIndexedAnimation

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
local Image = java_lazy("javax.microedition.lcdui.Image")
local Sprite = java_lazy("javax.microedition.lcdui.game.Sprite")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local IndexedAnimation = require("org.allbinary.animation.IndexedAnimation")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local ColorCompositeInterface = java_lazy("org.allbinary.graphics.color.ColorCompositeInterface")
local PrimitiveIntUtil = java_lazy("org.allbinary.logic.math.PrimitiveIntUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonLabels = java_lazy("org.allbinary.string.CommonLabels")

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

-- class table SpriteIndexedAnimation is declared before the requires
SpriteIndexedAnimation.__index = SpriteIndexedAnimation
SpriteIndexedAnimation.className = "SpriteIndexedAnimation"
SpriteIndexedAnimation.javaClassName = "org.allbinary.animation.image.sprite.SpriteIndexedAnimation"
setmetatable(SpriteIndexedAnimation, {__index = IndexedAnimation})
SpriteIndexedAnimation.java_implements = " ColorCompositeInterface "
SpriteIndexedAnimation.java_interfaces = function() return {ColorCompositeInterface} end

function SpriteIndexedAnimation:_init_fields()
    if self.sprite == nil then self.sprite = nil end
    if self.image == nil then self.image = nil end
    if self.basicColorArray == nil then self.basicColorArray = nil end
end


function SpriteIndexedAnimation._jinit(self, sprite, image, basicColorArray, animationBehavior)
    java_super_init(IndexedAnimation, self, animationBehavior)
    SpriteIndexedAnimation._init_fields(self)
        -- super(...) made self above
        self.sprite = sprite
        self.image = image
        self.basicColorArray = basicColorArray
        if not rawequal((self.basicColorArray.n or #self.basicColorArray), 0) and not rawequal(self:getSize(), (self.basicColorArray.n or #self.basicColorArray)) then
            error(require("java.lang.Exception").new(tostring(StringMaker.new():append(CommonLabels.getInstance().TOTAL_LABEL):appendint(self:getSize()):append("!="):appendint((self.basicColorArray.n or #self.basicColorArray)))), 0)
        end
    return self
end

function SpriteIndexedAnimation.new(...)
    local self = setmetatable({}, SpriteIndexedAnimation)
    SpriteIndexedAnimation._jinit(self, ...)
    return self
end


-- throws Exception
function SpriteIndexedAnimation:getAnimationSize()
        return self:getSize()
end
java_overload(SpriteIndexedAnimation, "getAnimationSize", 0, nil, "")


function SpriteIndexedAnimation:setBasicColorP(basicColor)
        for index = 0, (self.basicColorArray.n or #self.basicColorArray) - 1 do
            if rawequal(basicColor, self.basicColorArray[index + 1]) then
                self:setFrame(index)
                break
            end
        end
end
java_overload(SpriteIndexedAnimation, "setBasicColorP", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicColor")) end, "ClassOrInterfaceType:BasicColor")


function SpriteIndexedAnimation:getBasicColorP()
        if (self.basicColorArray.n or #self.basicColorArray) < self:getFrame() then
            return self.basicColorArray[self:getFrame() + 1]
        else
            return BasicColorFactory.getInstance().WHITE
        end
end
java_overload(SpriteIndexedAnimation, "getBasicColorP", 0, nil, "")


function SpriteIndexedAnimation:paintFrame(graphics, frame, x, y)
        self:setFrame(frame)
        self.sprite:setPosition(x, y)
        self.sprite:paint(graphics)
end
java_overload(SpriteIndexedAnimation, "paintFrame", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:,INT:")


function SpriteIndexedAnimation:paintXY(graphics, x, y)
        self.sprite:setPosition(x, y)
        self.sprite:paint(graphics)
end
java_overload(SpriteIndexedAnimation, "paintXY", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")


function SpriteIndexedAnimation:paint(graphics)
        self.sprite:paint(graphics)
end
java_overload(SpriteIndexedAnimation, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function SpriteIndexedAnimation:nextFrame()
        self.sprite:nextFrame()
end
java_overload(SpriteIndexedAnimation, "nextFrame", 0, nil, "")


function SpriteIndexedAnimation:previousFrame()
        self.sprite:prevFrame()
end
java_overload(SpriteIndexedAnimation, "previousFrame", 0, nil, "")


function SpriteIndexedAnimation:getSize()
        return self.sprite:getRawFrameCount()
end
java_overload(SpriteIndexedAnimation, "getSize", 0, nil, "")


function SpriteIndexedAnimation:setFrame(frame)
        self.sprite:setFrame(frame)
end
java_overload(SpriteIndexedAnimation, "setFrame", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function SpriteIndexedAnimation:getFrame()
        return self.sprite:getFrame()
end
java_overload(SpriteIndexedAnimation, "getFrame", 0, nil, "")


function SpriteIndexedAnimation:isLastFrame()
        if rawequal(self.sprite:getFrame(), self:getSize() - 1) then
            return true
        else
            return false
        end
end
java_overload(SpriteIndexedAnimation, "isLastFrame", 0, nil, "")


function SpriteIndexedAnimation:getLastFrame()
        return self:getSize()
end
java_overload(SpriteIndexedAnimation, "getLastFrame", 0, nil, "")


function SpriteIndexedAnimation:setSequence(sequence)
end
java_overload(SpriteIndexedAnimation, "setSequence", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) end, "ArrayType:[INT:")


function SpriteIndexedAnimation:getSequence()
        return PrimitiveIntUtil.getArrayInstance()
end
java_overload(SpriteIndexedAnimation, "getSequence", 0, nil, "")


-- throws Exception
function SpriteIndexedAnimation:close()
end
java_overload(SpriteIndexedAnimation, "close", 0, nil, "")


-- throws Throwable
function SpriteIndexedAnimation:finalize()
end
java_overload(SpriteIndexedAnimation, "finalize", 0, nil, "")

return SpriteIndexedAnimation

