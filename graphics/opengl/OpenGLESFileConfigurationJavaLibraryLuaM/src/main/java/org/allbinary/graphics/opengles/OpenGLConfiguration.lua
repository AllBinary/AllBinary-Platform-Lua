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

-- local Closeable = require("java.io.Closeable")
local DataInputStream = java_lazy("java.io.DataInputStream")
local InputStream = java_lazy("java.io.InputStream")
-- local OutputStream = require("java.io.OutputStream")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local AbDataOutputStream = java_lazy("org.allbinary.logic.io.AbDataOutputStream")
local FileStreamFactory = java_lazy("org.allbinary.logic.io.FileStreamFactory")
local StreamUtil = java_lazy("org.allbinary.logic.io.StreamUtil")
local FileFactory = java_lazy("org.allbinary.logic.io.file.FileFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local ChangedGameFeatureListener = java_lazy("org.allbinary.game.configuration.event.ChangedGameFeatureListener")
local Feature = java_lazy("org.allbinary.game.configuration.feature.Feature")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local MainFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.MainFeatureFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local NullCloseable = java_lazy("org.allbinary.logic.io.NullCloseable")
local OpenGLFeature = java_lazy("org.allbinary.graphics.opengles.OpenGLFeature")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")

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

-- class table OpenGLConfiguration is declared before the requires
OpenGLConfiguration.__index = OpenGLConfiguration
OpenGLConfiguration.className = "OpenGLConfiguration"
OpenGLConfiguration.javaClassName = "org.allbinary.graphics.opengles.OpenGLConfiguration"

function OpenGLConfiguration:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.FILE = "OpenGLConfiguration.dat"
    self.commonStrings = CommonStrings.getInstance()
    self.tsUtil = TsUtil.getInstance()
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
        local try_ok, try_error, try_value = pcall(function()
            if FileFactory.getInstance():isFile(self.FILE) then
                self:read()
            else
                self:write()
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function OpenGLConfiguration.new(...)
    local self = setmetatable({}, OpenGLConfiguration)
    OpenGLConfiguration._jinit(self, ...)
    return self
end


-- throws Exception
function OpenGLConfiguration:read()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        local fileInputStreamFactory = FileStreamFactory.getInstance()
        local fileInputStream = fileInputStreamFactory:getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE)
        local dataInputStream = DataInputStream.new(fileInputStream)
        local openGLValue = dataInputStream:readInt()
        if rawequal(openGLValue, 0) then
            self:setOpenGL(false)
        elseif rawequal(openGLValue, 1) then
            self:setOpenGL(true)
        else
            error(require("java.lang.Exception").new("Invalid OpenGL Setting"), 0)
        end
        local version = dataInputStream:readUTF()
        if rawequal(self.tsUtil:compareTo(version, openGLFeatureFactory.OPENGL_AUTO_SELECT:getName()), 0) then
            self:setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT)
        elseif rawequal(self.tsUtil:compareTo(version, openGLFeatureFactory.OPENGL_MINIMUM:getName()), 0) then
            self:setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM)
        else
            error(require("java.lang.Exception").new(require("allbinary_java").to_string("OpenGLConfiguration: Error reading version selector: ") .. require("allbinary_java").to_string(version)), 0)
        end
        local type = dataInputStream:readUTF()
        if rawequal(self.tsUtil:compareTo(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD:getName()), 0) then
            self:setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        elseif rawequal(self.tsUtil:compareTo(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS:getName()), 0) then
            self:setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        else
            error(require("java.lang.Exception").new("OpenGLConfiguration: Error reading image color"), 0)
        end
        local imageColor = dataInputStream:readUTF()
        if rawequal(self.tsUtil:compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName()), 0) then
            self:setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        elseif rawequal(self.tsUtil:compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName()), 0) then
            self:setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        elseif rawequal(self.tsUtil:compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName()), 0) then
            self:setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        else
            error(require("java.lang.Exception").new(require("allbinary_java").to_string("OpenGLConfiguration: Error reading image color: ") .. require("allbinary_java").to_string(imageColor)), 0)
        end
        local color = dataInputStream:readUTF()
        if rawequal(self.tsUtil:compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444:getName()), 0) then
            self:setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
        elseif rawequal(self.tsUtil:compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565:getName()), 0) then
            self:setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
        elseif rawequal(self.tsUtil:compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888:getName()), 0) then
            self:setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
        else
            error(require("java.lang.Exception").new(require("allbinary_java").to_string("OpenGLConfiguration: Error reading color: ") .. require("allbinary_java").to_string(color)), 0)
        end
        PreLogUtil.put(require("allbinary_java").to_string("Read Configuration: ") .. require("allbinary_java").to_string(tostring(self)), self, "read")
end


-- throws Exception
function OpenGLConfiguration:write()
        local closeable = NullCloseable.NULL_CLOSEABLE
        local try_ok, try_error, try_value = pcall(function()
            PreLogUtil.put(require("allbinary_java").to_string("Write Configuration: ") .. require("allbinary_java").to_string(tostring(self)), self, "write")
            local fileInputStreamFactory = FileStreamFactory.getInstance()
            local fileOutputStream = fileInputStreamFactory:getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE)
            local dataOutputStream = AbDataOutputStream.new(fileOutputStream)
            closeable = dataOutputStream
            if self:isOpenGL() then
                dataOutputStream:writeInt(1)
            else
                dataOutputStream:writeInt(0)
            end
            dataOutputStream:writeUTF(self:getVersionSelector():getName())
            dataOutputStream:writeUTF(self:getType():getName())
            dataOutputStream:writeUTF(self:getImageColor():getName())
            dataOutputStream:writeUTF(self:getColor():getName())
            dataOutputStream:flush()
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            error(e, 0)
        end
        do -- finally
            StreamUtil.getInstance():close(closeable)
        end
end


-- throws Exception
function OpenGLConfiguration:init()
        local features = Features.getInstance()
        if ChangedGameFeatureListener.getInstance():isChangedFeature(MainFeatureFactory.getInstance().STATIC) then
            local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
            if self:isOpenGL() then
                if features:isFeature(openGLFeatureFactory.OPENGL_2D) or features:isFeature(openGLFeatureFactory.OPENGL_3D) or features:isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) then
                    if not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
                        self.logUtil:putF("Turning on OpenGL as Default", self, self.commonStrings.INIT)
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
                    self.logUtil:putF("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", self, self.commonStrings.INIT)
                end
            else
                self.logUtil:putF("OpenGL is Off", self, self.commonStrings.INIT)
            end
        else
            if self:isOpenGL() and not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
                PreLogUtil.put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", self, self.commonStrings.INIT)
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
        if modified then
            self:write()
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

