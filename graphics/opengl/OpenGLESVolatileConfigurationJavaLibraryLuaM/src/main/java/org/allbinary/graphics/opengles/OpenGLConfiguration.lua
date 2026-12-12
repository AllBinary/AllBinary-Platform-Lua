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
-- package org.allbinary.graphics.opengles

local OpenGLConfiguration = {}
package.loaded["org.allbinary.graphics.opengles.OpenGLConfiguration"] = OpenGLConfiguration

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

local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local ChangedGameFeatureListener = java_lazy("org.allbinary.game.configuration.event.ChangedGameFeatureListener")
local Feature = java_lazy("org.allbinary.game.configuration.feature.Feature")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local MainFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.MainFeatureFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local OpenGLFeature = java_lazy("org.allbinary.graphics.opengles.OpenGLFeature")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")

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

-- class table OpenGLConfiguration is declared before the requires
OpenGLConfiguration.__index = OpenGLConfiguration
OpenGLConfiguration.className = "OpenGLConfiguration"
OpenGLConfiguration.javaClassName = "org.allbinary.graphics.opengles.OpenGLConfiguration"

function OpenGLConfiguration:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings = CommonStrings.getInstance()
    self.opengl = false
    self.type = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD
    self.imageColor = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
    self.color = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
    self.versionSelector = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT
end


function OpenGLConfiguration.getInstance()
        if rawequal(OpenGLConfiguration.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            OpenGLConfiguration.instance_f = OpenGLConfiguration.new()
        end
        return OpenGLConfiguration.instance_f
end


function OpenGLConfiguration._jinit(self)
    OpenGLConfiguration._init_fields(self)
    return self
end

function OpenGLConfiguration.new(...)
    local self = setmetatable({}, OpenGLConfiguration)
    OpenGLConfiguration._jinit(self, ...)
    return self
end


function OpenGLConfiguration:write()
end


-- throws Exception
function OpenGLConfiguration:init()
        local features = Features.getInstance()
        if ChangedGameFeatureListener.getInstance():isChangedFeature(MainFeatureFactory.getInstance().STATIC) then
            if self:isOpenGL() then
                if not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
                    self.logUtil:putF("Turning on OpenGL", self, self.commonStrings.INIT)
                    features:addDefault(OpenGLFeatureFactory.getInstance().OPENGL)
                    self.logUtil:putF(require("allbinary_java").to_string("Using OpenGL Type Feature: ") .. require("allbinary_java").to_string(self:getType()), self, self.commonStrings.INIT)
                    features:addDefault(self:getType())
                    self.logUtil:putF(require("allbinary_java").to_string("Using OpenGL ImageColor Feature: ") .. require("allbinary_java").to_string(self:getImageColor()), self, self.commonStrings.INIT)
                    features:addDefault(self:getImageColor())
                    self.logUtil:putF(require("allbinary_java").to_string("Using OpenGL Color Feature: ") .. require("allbinary_java").to_string(self:getColor()), self, self.commonStrings.INIT)
                    features:addDefault(self:getColor())
                    self.logUtil:putF(require("allbinary_java").to_string("Using OpenGL Version Selector Feature: ") .. require("allbinary_java").to_string(self:getVersionSelector()), self, self.commonStrings.INIT)
                    features:addDefault(self:getVersionSelector())
                end
            else
                self.logUtil:putF("OpenGL is Off", self, self.commonStrings.INIT)
            end
        else
            if self:isOpenGL() and not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
                PreLogUtil.put("OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", self, self.commonStrings.INIT)
            end
        end
        PreLogUtil.put(tostring(self), self, self.commonStrings.INIT)
end


-- throws Exception
function OpenGLConfiguration:update(gameFeature, colorLocked)
        local features = Features.getInstance()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        local modified = false
        if rawequal(gameFeature, openGLFeatureFactory.OPENGL) then
            if features:isFeature(gameFeature) then
                if not (self:isOpenGL()) then
                    self:setOpenGL(true)
                    modified = true
                end
            else
                if self:isOpenGL() then
                    self:setOpenGL(false)
                    modified = true
                end
            end
        end
        if rawequal(gameFeature, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_AS_GAME_THREAD) then
            if features:isFeature(gameFeature) then
                if not rawequal(gameFeature, self:getType()) then
                    self:setType(gameFeature)
                    modified = true
                end
            end
        end
        if rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) or rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) or rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) then
            if features:isFeature(gameFeature) then
                if not rawequal(self:getImageColor(), gameFeature) then
                    self:setImageColor(gameFeature)
                    if colorLocked then
                        if rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) then
                            self:setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
                        elseif rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) then
                            self:setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
                        elseif rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) then
                            self:setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
                        end
                    end
                    modified = true
                end
            end
        end
        if rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888) then
            if features:isFeature(gameFeature) then
                if not rawequal(self:getColor(), gameFeature) then
                    self:setColor(gameFeature)
                    modified = true
                end
            end
        end
        if rawequal(gameFeature, openGLFeatureFactory.OPENGL_AUTO_SELECT) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_MINIMUM) then
            if features:isFeature(gameFeature) then
                self:setVersionSelector(gameFeature)
            end
            modified = true
        end
end


function OpenGLConfiguration:setOpenGL(opengl)
        self.opengl = opengl
end


function OpenGLConfiguration:isOpenGL()
        return self.opengl
end


function OpenGLConfiguration:setImageColor(imageColor)
        self.imageColor = imageColor
end


function OpenGLConfiguration:getImageColor()
        return self.imageColor
end


function OpenGLConfiguration:setColor(color)
        self.color = color
end


function OpenGLConfiguration:getColor()
        return self.color
end


function OpenGLConfiguration:setVersionSelector(versionSelector)
        self.versionSelector = versionSelector
end


function OpenGLConfiguration:getVersionSelector()
        return self.versionSelector
end


function OpenGLConfiguration:setType(type)
        self.type = type
end


function OpenGLConfiguration:getType()
        return self.type
end


function OpenGLConfiguration:toString()
        local stringBuffer = StringMaker.new()
        local stringUtil = StringUtil.getInstance()
        stringBuffer:append(" isOpenGL: ")
        stringBuffer:appendboolean(self:isOpenGL())
        stringBuffer:append(" VersionSelector: ")
        stringBuffer:append(stringUtil:toString(self:getVersionSelector()))
        stringBuffer:append(" Type: ")
        stringBuffer:append(stringUtil:toString(self:getType()))
        stringBuffer:append(" Image Color: ")
        stringBuffer:append(stringUtil:toString(self:getImageColor()))
        stringBuffer:append(" Color: ")
        stringBuffer:append(stringUtil:toString(self:getColor()))
        return tostring(stringBuffer)
end
OpenGLConfiguration.__tostring = function(self) return self:toString() end

OpenGLConfiguration.instance_f = NullUtil.getInstance().NULL_OBJECT

return OpenGLConfiguration

