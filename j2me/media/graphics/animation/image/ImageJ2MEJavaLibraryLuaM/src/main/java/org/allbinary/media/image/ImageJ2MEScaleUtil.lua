--
-- AllBinary Open License Version 1
-- Copyright (c) 2023 AllBinary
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

local ImageJ2MEScaleUtil = {}
package.loaded["org.allbinary.media.image.ImageJ2MEScaleUtil"] = ImageJ2MEScaleUtil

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

-- class table ImageJ2MEScaleUtil is declared before the requires
ImageJ2MEScaleUtil.__index = ImageJ2MEScaleUtil
ImageJ2MEScaleUtil.className = "ImageJ2MEScaleUtil"
ImageJ2MEScaleUtil.javaClassName = "org.allbinary.media.image.ImageJ2MEScaleUtil"


function ImageJ2MEScaleUtil.getInstance()
        return ImageJ2MEScaleUtil.instance_f
end


function ImageJ2MEScaleUtil._jinit(self)
    return self
end

function ImageJ2MEScaleUtil.new(...)
    local self = setmetatable({}, ImageJ2MEScaleUtil)
    ImageJ2MEScaleUtil._jinit(self, ...)
    return self
end


-- throws Exception
function ImageJ2MEScaleUtil:scaleArray(images, width, height)
        local scaledImages = java_new_array(nil, (images.n or #images))
        do
            local index = (images.n or #images)
            while (function() index = index - 1 return index end)() >= 0 do
            scaledImages[index + 1] = self:scale(images[index + 1], width, height)
            end
        end
        return scaledImages
end


-- throws Exception
function ImageJ2MEScaleUtil:scale(image, width, height)
        local sourceWidth = image:getWidth()
        local sourceHeight = image:getHeight()
        local originalData = java_typed_array("I", java_new_array(0, image:getWidth() * image:getHeight()))
        image:getRGB(originalData, 0, image:getWidth(), 0, 0, image:getWidth(), image:getHeight())
        local scaledData = java_typed_array("I", java_new_array(0, width * height))
        local heightRatioFactor = java_idiv((8 * sourceHeight), height)
        local widthRatioFactor = java_idiv((8 * sourceWidth), width)
        local scaledIndex = (scaledData.n or #scaledData) - 1
        local dx = 0
        local dy = 0
        do
            local index = height
            while (function() index = index - 1 return index end)() >= 0 do
            dy = (((index * heightRatioFactor)) // (1 << (3)))
            do
                local index2 = width
                while (function() index2 = index2 - 1 return index2 end)() >= 0 do
                dx = (((index2 * widthRatioFactor)) // (1 << (3)))
                scaledData[(function() local value = scaledIndex scaledIndex = value - 1 return value end)() + 1] = originalData[(sourceWidth * dy) + dx + 1]
                end
            end
            end
        end
        local scaledImage = Image.createRGBImage(scaledData, width, height, true)
        return scaledImage
end

ImageJ2MEScaleUtil.instance_f = ImageJ2MEScaleUtil.new()

return ImageJ2MEScaleUtil

