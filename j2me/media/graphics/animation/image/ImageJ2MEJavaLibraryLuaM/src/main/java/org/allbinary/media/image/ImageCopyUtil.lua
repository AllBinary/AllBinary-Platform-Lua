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
-- package org.allbinary.media.image

local ImageCopyUtil = {}
package.loaded["org.allbinary.media.image.ImageCopyUtil"] = ImageCopyUtil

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
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GameFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GameFeatureFactory")
local Anchor = java_lazy("org.allbinary.graphics.Anchor")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local ImageCreationUtil = java_lazy("org.allbinary.media.image.ImageCreationUtil")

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

-- class table ImageCopyUtil is declared before the requires
ImageCopyUtil.__index = ImageCopyUtil
ImageCopyUtil.className = "ImageCopyUtil"
ImageCopyUtil.javaClassName = "org.allbinary.media.image.ImageCopyUtil"

function ImageCopyUtil:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings = CommonStrings.getInstance()
    self.imageCreationUtil = ImageCreationUtil.getInstance()
    self.anchor = Anchor.TOP_LEFT
    self.gameFeatureFactory = GameFeatureFactory.getInstance()
    self.features = Features.getInstance()
    self.NO_COPY = "J2ME does not need to copy images after initial loading"
end


function ImageCopyUtil.getInstance()
        return ImageCopyUtil.instance_f
end


function ImageCopyUtil._jinit(self)
    ImageCopyUtil._init_fields(self)
    return self
end

function ImageCopyUtil.new(...)
    local self = setmetatable({}, ImageCopyUtil)
    ImageCopyUtil._jinit(self, ...)
    return self
end


-- throws Exception
function ImageCopyUtil:createImageForRotation(originalImage)
        return self:createImage(originalImage)
end


-- throws Exception
function ImageCopyUtil:createImage(originalImage)
        if not (self.features:isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) then
            self.logUtil:put(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR, require("java.lang.Exception").new())
            return originalImage
        end
        local image = self.imageCreationUtil:createImageWH(originalImage:getWidth(), originalImage:getHeight())
        if image:isMutable() then
            image:getGraphics():drawImage(originalImage, 0, 0, self.anchor)
            return image
        else
            error(require("java.lang.Exception").new("Not Mutable"), 0)
        end
end


-- throws Exception
function ImageCopyUtil:createImageScale(originalImage, canvasScale, resize)
        if not (self.features:isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) then
            self.logUtil:put(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR, require("java.lang.Exception").new())
            return originalImage
        end
        local newWidth = java_int((originalImage:getWidth() * canvasScale))
        local newHeight = java_int((originalImage:getHeight() * canvasScale))
        if resize then
            if newWidth < newHeight then
                newWidth = newHeight
            end
            if newHeight < newWidth then
                newHeight = newWidth
            end
        end
        local image = self.imageCreationUtil:createImageWH(newWidth, newHeight)
        if image:isMutable() then
            local halfWidthDelta = java_idiv((newWidth - originalImage:getWidth()), 2)
            local halfHeightDelta = java_idiv((newHeight - originalImage:getHeight()), 2)
            local graphics = image:getGraphics()
            graphics:drawImage(originalImage, halfWidthDelta, halfHeightDelta, self.anchor)
            return image
        else
            error(require("java.lang.Exception").new("Not Mutable"), 0)
        end
end

ImageCopyUtil.instance_f = ImageCopyUtil.new()

return ImageCopyUtil

