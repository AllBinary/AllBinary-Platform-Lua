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
-- package org.allbinary.logic.string

local StringUtil = {}
package.loaded["org.allbinary.logic.string.StringUtil"] = StringUtil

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
local JsMethod = java_lazy("jsinterop.annotations.JsMethod")
local JsConstructor = java_lazy("jsinterop.annotations.JsConstructor")
local JsProperty = java_lazy("jsinterop.annotations.JsProperty")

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

-- class table StringUtil is declared before the requires
StringUtil.__index = StringUtil
StringUtil.className = "StringUtil"
StringUtil.javaClassName = "org.allbinary.logic.string.StringUtil"

function StringUtil:_init_fields()
    self.INIT_STRING = tostring("")
    self.NULL_STRING = "null"
    self.EMPTY_STRING = ""
    self.ONE_EMPTY_STRING_ARRAY = {self.EMPTY_STRING}
    self.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = java_new_array(nil, 0, 0)
    self.stringArray = java_new_array(nil, 0)
end


function StringUtil.getInstance()
        return StringUtil.instance_f
end


function StringUtil._jinit(self)
    StringUtil._init_fields(self)
    return self
end

function StringUtil.new(...)
    local self = setmetatable({}, StringUtil)
    StringUtil._jinit(self, ...)
    return self
end


function StringUtil:getNonNull(string_)
        return string_
end


function StringUtil:getArrayInstance()
        return self.stringArray
end


function StringUtil:count(string_, aChar)
        local count = 0
        local size = #string_
        for index = 0, size - 1 do
            if rawequal(string.sub(string_, (index) + 1, (index) + 1), aChar) then
                count = count + 1
            end
        end
        return count
end


function StringUtil:toString(anyType)
        if not rawequal(anyType, nil) then
            return tostring(anyType)
        else
            return self.NULL_STRING
        end
end

StringUtil.instance_f = StringUtil.new()

return StringUtil

