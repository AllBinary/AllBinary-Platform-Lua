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
-- package org.allbinary.logic.communication.log

local LogUtil = {}
package.loaded["org.allbinary.logic.communication.log.LogUtil"] = LogUtil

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

local JsType = java_lazy("jsinterop.annotations.JsType")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local PlayN = java_lazy("playn.core.PlayN")
local JsMethod = java_lazy("jsinterop.annotations.JsMethod")
local JsConstructor = java_lazy("jsinterop.annotations.JsConstructor")
local Log = java_lazy("org.allbinary.logic.communication.log.Log")
local LogFormatUtil = java_lazy("org.allbinary.logic.communication.log.LogFormatUtil")
local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")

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

--ActualPlatform
-- class table LogUtil is declared before the requires
LogUtil.__index = LogUtil
LogUtil.className = "LogUtil"
LogUtil.javaClassName = "org.allbinary.logic.communication.log.LogUtil"

function LogUtil:_init_fields()
    self.logFormatUtil = LogFormatUtil.getInstance()
    self.LOG_SUCCESS = "org.allbinary: "
end


function LogUtil.getInstance()
        return LogUtil.instance_f
end


function LogUtil._jinit(self)
    LogUtil._init_fields(self)
    return self
end

function LogUtil.new(...)
    local self = setmetatable({}, LogUtil)
    LogUtil._jinit(self, ...)
    return self
end


function LogUtil:putL(log)
        if rawequal(log, nil) then
            return
        end
        local specialMessage = log:getSpecialMessage()
        local anyType = log:getObject()
        local functionName = log:getFunctionName()
        local exception = log:getThrowable()
        self:put(specialMessage, anyType, functionName, exception)
end


function LogUtil:putF(specialMessage, anyType, functionName)
        local className = PreLogUtil.getClassName(anyType)
        if rawequal(className, nil) then
            className = CommonStrings.getInstance().EMPTY
        end
        local message = self.logFormatUtil:getS(className, functionName, specialMessage)
        local playN = PlayN.getInstance()
        playN:log():debug(require("allbinary_java").to_string(self.LOG_SUCCESS) .. require("allbinary_java").to_string(message))
end


function LogUtil:putFS(specialMessage, className, functionName)
        local message = self.logFormatUtil:getS(className, functionName, specialMessage)
        local playN = PlayN.getInstance()
        playN:log():debug(require("allbinary_java").to_string(self.LOG_SUCCESS) .. require("allbinary_java").to_string(message))
end


function LogUtil:put(specialMessage, anyType, functionName, exception)
        local className = PreLogUtil.getClassName(anyType)
        if rawequal(className, nil) then
            className = CommonStrings.getInstance().EMPTY
        end
        local message = self.logFormatUtil:get(className, functionName, specialMessage, exception)
        local playN = PlayN.getInstance()
        if not rawequal(exception, nil) then
            playN:log():error(require("allbinary_java").to_string(self.LOG_SUCCESS) .. require("allbinary_java").to_string(message), exception)
        else
            playN:log():debug(require("allbinary_java").to_string(self.LOG_SUCCESS) .. require("allbinary_java").to_string(message))
        end
end

LogUtil.instance_f = LogUtil.new()

return LogUtil

