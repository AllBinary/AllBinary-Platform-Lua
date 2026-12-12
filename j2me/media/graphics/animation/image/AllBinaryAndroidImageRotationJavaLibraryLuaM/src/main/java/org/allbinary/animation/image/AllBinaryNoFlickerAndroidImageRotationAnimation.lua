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
-- package org.allbinary.animation.image

local AllBinaryNoFlickerAndroidImageRotationAnimation = {}
package.loaded["org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation"] = AllBinaryNoFlickerAndroidImageRotationAnimation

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

local Matrix = java_lazy("android.graphics.Matrix")
local Image = java_lazy("javax.microedition.lcdui.Image")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local AngleInfo = java_lazy("org.allbinary.math.AngleInfo")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local AndroidImageUtil = java_lazy("org.allbinary.media.image.AndroidImageUtil")
local ImageCopyUtil = java_lazy("org.allbinary.media.image.ImageCopyUtil")
local ImageModifierUtil = java_lazy("org.allbinary.media.image.ImageModifierUtil")
local ImageBaseRotationAnimation = require("org.allbinary.animation.image.ImageBaseRotationAnimation")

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

-- class table AllBinaryNoFlickerAndroidImageRotationAnimation is declared before the requires
AllBinaryNoFlickerAndroidImageRotationAnimation.__index = AllBinaryNoFlickerAndroidImageRotationAnimation
AllBinaryNoFlickerAndroidImageRotationAnimation.className = "AllBinaryNoFlickerAndroidImageRotationAnimation"
AllBinaryNoFlickerAndroidImageRotationAnimation.javaClassName = "org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation"
setmetatable(AllBinaryNoFlickerAndroidImageRotationAnimation, {__index = ImageBaseRotationAnimation})

function AllBinaryNoFlickerAndroidImageRotationAnimation:_init_fields()
    self.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate()
    self.androidImageUtil = AndroidImageUtil.getInstance()
    self.matrix = Matrix.new()
    if self.halfWidth == nil then self.halfWidth = 0 end
    if self.halfHeight == nil then self.halfHeight = 0 end
    if self.increment == nil then self.increment = 0 end
    if self.originalImage == nil then self.originalImage = nil end
    self.twoImages = java_new_array(nil, 2)
    if self.imageToShow == nil then self.imageToShow = nil end
    if self.bufferedImageIndex == nil then self.bufferedImageIndex = 0 end
end


function AllBinaryNoFlickerAndroidImageRotationAnimation._jinit(self, originalImage, image, angleInfo, totalAngle, animationBehavior)
    java_super_init(ImageBaseRotationAnimation, self, image, angleInfo, totalAngle, animationBehavior)
    AllBinaryNoFlickerAndroidImageRotationAnimation._init_fields(self)
        -- super(...) made self above
        self.originalImage = originalImage
        self.halfWidth = (((image:getWidth()) // (1 << (1))))
        self.halfHeight = (((image:getHeight()) // (1 << (1))))
        self.increment = ((java_int((self.angleInfo:getAngleIncrementInfo():getAngleIncrement())) + 0x8000 & 0xFFFF) - 0x8000)
        self.imageToShow = image
        self.twoImages[1] = image
        self.twoImages[2] = ImageCopyUtil.getInstance():createImage(image)
    return self
end

function AllBinaryNoFlickerAndroidImageRotationAnimation.new(...)
    local self = setmetatable({}, AllBinaryNoFlickerAndroidImageRotationAnimation)
    AllBinaryNoFlickerAndroidImageRotationAnimation._jinit(self, ...)
    return self
end


function AllBinaryNoFlickerAndroidImageRotationAnimation:setBasicColorP(basicColor)
        local changed = false
        if rawequal(self:getBasicColorP(), nil) or not rawequal(require("allbinary_java").number_value(self:getBasicColorP(), "intValue"), require("allbinary_java").number_value(basicColor, "intValue")) then
            self.imageModifierUtil:setColor(self.originalImage, self.imageToShow, 0, basicColor)
            changed = true
        end
        java_super(ImageBaseRotationAnimation, "setBasicColorP", 1)(self, basicColor)
        if changed then
            self.matrix:setRotate(0.0, (self.halfWidth + 0.0), (self.halfHeight + 0.0))
            self:updateImage()
        end
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "setBasicColorP", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicColor")) end, "ClassOrInterfaceType:BasicColor")


function AllBinaryNoFlickerAndroidImageRotationAnimation:changeBasicColor(basicColor)
        self:setBasicColorP(basicColor)
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "changeBasicColor", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicColor")) end, "ClassOrInterfaceType:BasicColor")


function AllBinaryNoFlickerAndroidImageRotationAnimation:setAlpha(alpha)
        local changed = false
        if not rawequal(self.alphaP, alpha) then
            changed = true
        end
        java_super(ImageBaseRotationAnimation, "setAlpha", 1)(self, alpha)
        self.imageModifierUtil:setAlpha(self.originalImage, self.imageToShow, 0, self.alphaP)
        if changed then
            self.matrix:setRotate(0.0, (self.halfWidth + 0.0), (self.halfHeight + 0.0))
            self:updateImage()
        end
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "setAlpha", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function AllBinaryNoFlickerAndroidImageRotationAnimation:nextRotation()
        java_super(ImageBaseRotationAnimation, "nextRotation", 0)(self)
        self.matrix:setRotate((self.increment + 0.0), (self.halfWidth + 0.0), (self.halfHeight + 0.0))
        self:updateImage()
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "nextRotation", 0, nil, "")


function AllBinaryNoFlickerAndroidImageRotationAnimation:previousRotation()
        java_super(ImageBaseRotationAnimation, "previousRotation", 0)(self)
        self.matrix:setRotate((-self.increment + 0.0), (self.halfWidth + 0.0), (self.halfHeight + 0.0))
        self:updateImage()
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "previousRotation", 0, nil, "")


function AllBinaryNoFlickerAndroidImageRotationAnimation:updateImage()
        self.androidImageUtil:rotate(self.twoImages[self.bufferedImageIndex + 1], self.originalImage, self.matrix, self.imageModifierUtil.paint)
        self:swap()
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "updateImage", 0, nil, "")


function AllBinaryNoFlickerAndroidImageRotationAnimation:setFrame(index)
        local currentFrame = self.circularIndexUtil:getIndex()
        self.circularIndexUtil:setIndex(index)
        local newFrame = self.circularIndexUtil:getIndex()
        self.angleInfo:adjustAngle(newFrame)
        self.matrix:setRotate(((newFrame - currentFrame) + 0.0) * (self.increment + 0.0), (self.halfWidth + 0.0), (self.halfHeight + 0.0))
        self:updateImage()
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "setFrame", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function AllBinaryNoFlickerAndroidImageRotationAnimation:swap()
        self.imageToShow = self.twoImages[self.bufferedImageIndex + 1]
        if rawequal(self.bufferedImageIndex, 0) then
            self.bufferedImageIndex = 1
        else
            self.bufferedImageIndex = 0
        end
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "swap", 0, nil, "")


function AllBinaryNoFlickerAndroidImageRotationAnimation:paintXY(graphics, x, y)
        graphics:drawImage(self.imageToShow, x, y, self.anchor)
end
java_overload(AllBinaryNoFlickerAndroidImageRotationAnimation, "paintXY", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")

return AllBinaryNoFlickerAndroidImageRotationAnimation

