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
-- package org.allbinary.input.motion.button

local TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded["org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory"] = TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory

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

local Image = java_lazy("javax.microedition.lcdui.Image")
local AnimationBehaviorFactory = java_lazy("org.allbinary.animation.AnimationBehaviorFactory")
local NullAnimationFactory = java_lazy("org.allbinary.animation.NullAnimationFactory")
local OneRowSpriteIndexedAnimationFactory = java_lazy("org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory")
local BaseResourceAnimationInterfaceFactoryInterfaceFactory = require("org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local ResourceLoadingLevelFactory = java_lazy("org.allbinary.game.resource.ResourceLoadingLevelFactory")
local ProgressCanvas = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvas")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local StdUtil = java_lazy("org.allbinary.logic.StdUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local OperatingSystemFactory = java_lazy("org.allbinary.logic.system.os.OperatingSystemFactory")
local ImageCompleteUtil = java_lazy("org.allbinary.media.image.ImageCompleteUtil")
local TouchButtonBlankResource = java_lazy("org.allbinary.input.motion.button.TouchButtonBlankResource")
local TouchButtonDownResource = java_lazy("org.allbinary.input.motion.button.TouchButtonDownResource")
local TouchButtonGenericActionResource = java_lazy("org.allbinary.input.motion.button.TouchButtonGenericActionResource")
local TouchButtonResource = java_lazy("org.allbinary.input.motion.button.TouchButtonResource")
local TouchButtonStartResource = java_lazy("org.allbinary.input.motion.button.TouchButtonStartResource")
local TouchButtonStrafeLeftResource = java_lazy("org.allbinary.input.motion.button.TouchButtonStrafeLeftResource")
local TouchButtonStrafeRightResource = java_lazy("org.allbinary.input.motion.button.TouchButtonStrafeRightResource")
local TouchButtonTurnLeftResource = java_lazy("org.allbinary.input.motion.button.TouchButtonTurnLeftResource")
local TouchButtonTurnRightResource = java_lazy("org.allbinary.input.motion.button.TouchButtonTurnRightResource")
local TouchButtonUpResource = java_lazy("org.allbinary.input.motion.button.TouchButtonUpResource")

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

-- class table TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory is declared before the requires
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.__index = TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.className = "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory"
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.javaClassName = "org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory"
setmetatable(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, {__index = BaseResourceAnimationInterfaceFactoryInterfaceFactory})


function TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory()
        return TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.new("TouchButton Animations")
end


function TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory._jinit(self, name)
    java_super_init(BaseResourceAnimationInterfaceFactoryInterfaceFactory, self, name, StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable())
        -- super(...) made self above
    return self
end

function TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.new(...)
    local self = setmetatable({}, TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory)
    TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
    return self
end


-- throws Exception
function TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory:init(level)
        self:initImageCache(ImageCacheFactory.getInstance(), level)
end
java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "init", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory:initImageCache(imageCache, level)
        if self:isInitialized() then
            return
        end
        local portion = 140
        local loadingString = tostring(StringMaker.new():append(tostring(self)):append(" Loading: "))
        local index = 0
        local progressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        local touchButtonBlankResource = TouchButtonBlankResource.getInstance()
        local touchButtonGenericActionResource = TouchButtonGenericActionResource.getInstance()
        local touchButtonStartResource = TouchButtonStartResource.getInstance()
        local touchButtonUpResource = TouchButtonUpResource.getInstance()
        local touchButtonDownResource = TouchButtonDownResource.getInstance()
        local touchButtonTurnLeftResource = TouchButtonTurnLeftResource.getInstance()
        local touchButtonTurnRightResource = TouchButtonTurnRightResource.getInstance()
        local touchButtonStrafeLeftResource = TouchButtonStrafeLeftResource.getInstance()
        local touchButtonStrafeRightResource = TouchButtonStrafeRightResource.getInstance()
        local touchButtonBlankResourceImage = imageCache:getWithKey(touchButtonBlankResource.RESOURCE)
        local touchButtonGenericActionResourceImage = imageCache:getWithKey(touchButtonGenericActionResource.RESOURCE)
        local touchButtonStartResourceImage = imageCache:getWithKey(touchButtonStartResource.RESOURCE)
        local touchButtonUpResourceImage = imageCache:getWithKey(touchButtonUpResource.RESOURCE)
        local touchButtonDownResourceImage = imageCache:getWithKey(touchButtonDownResource.RESOURCE)
        local touchButtonTurnLeftResourceImage = imageCache:getWithKey(touchButtonTurnLeftResource.RESOURCE)
        local touchButtonTurnRightResourceImage = imageCache:getWithKey(touchButtonTurnRightResource.RESOURCE)
        local touchButtonStrafeLeftResourceImage = imageCache:getWithKey(touchButtonStrafeLeftResource.RESOURCE)
        local touchButtonStrafeRightResourceImage = imageCache:getWithKey(touchButtonStrafeRightResource.RESOURCE)
        local nullAnimationFactory = NullAnimationFactory.getFactoryInstance()
        if OperatingSystemFactory.getInstance():getOperatingSystemInstance():isOverScan() then
            imageCache:getWithKey(TouchButtonStartResource.getInstance().HINT)
        end
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        local imageCompleteUtil = ImageCompleteUtil.getInstance()
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonBlankResourceImage, touchButtonBlankResource.RESOURCE)
        self:add(touchButtonBlankResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonBlankResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonBlankResource.HINT, nullAnimationFactory)
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonGenericActionResourceImage, touchButtonGenericActionResource.RESOURCE)
        self:add(touchButtonGenericActionResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonGenericActionResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonGenericActionResource.HINT, nullAnimationFactory)
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonStartResourceImage, touchButtonStartResource.RESOURCE)
        self:add(touchButtonStartResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStartResourceImage, AnimationBehaviorFactory.getInstance()))
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonUpResourceImage, touchButtonUpResource.RESOURCE)
        self:add(touchButtonUpResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonUpResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonUpResource.HINT, nullAnimationFactory)
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonDownResourceImage, touchButtonDownResource.RESOURCE)
        self:add(touchButtonDownResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonDownResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonDownResource.HINT, nullAnimationFactory)
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonTurnLeftResourceImage, touchButtonTurnLeftResource.RESOURCE)
        self:add(touchButtonTurnLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonTurnLeftResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonTurnLeftResource.HINT, nullAnimationFactory)
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonTurnRightResourceImage, touchButtonTurnRightResource.RESOURCE)
        self:add(touchButtonTurnRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonTurnRightResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonTurnRightResource.HINT, nullAnimationFactory)
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonStrafeLeftResourceImage, touchButtonStrafeLeftResource.RESOURCE)
        self:add(touchButtonStrafeLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonStrafeLeftResource.HINT, nullAnimationFactory)
        progressCanvas:addPortion(portion, loadingString, (function() local value = index index = value + 1 return value end)())
        imageCompleteUtil:waitForImage(touchButtonStrafeRightResourceImage, touchButtonStrafeRightResource.RESOURCE)
        self:add(touchButtonStrafeRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStrafeRightResourceImage, AnimationBehaviorFactory.getInstance()))
        self:add(touchButtonStrafeRightResource.HINT, nullAnimationFactory)
        if OperatingSystemFactory.getInstance():getOperatingSystemInstance():isOverScan() then
            local touchButtonStartHintResource = imageCache:getWithKey(TouchButtonStartResource.getInstance().HINT)
            self:add(touchButtonStartResource.HINT, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStartHintResource, AnimationBehaviorFactory.getInstance()))
        else
            self:add(touchButtonStartResource.HINT, nullAnimationFactory)
        end
        java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init", 1)(self, level)
end
java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "initImageCache", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) and type(java_a2) == "number" end, "ClassOrInterfaceType:ImageCache,INT:")


function TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory:isLoadingLevel(level)
        local resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
        if rawequal(level, resourceLoadingLevelFactory.LOAD_TOUCH:getLevel()) then
            return true
        else
            return java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1)(self, level)
        end
end
java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory:isFeature()
        if not (Features.getInstance():isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
            return true
        else
            return false
        end
end
java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature", 0, nil, "")

return TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory

