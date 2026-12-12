-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary

local TsUtil = {}
package.loaded["org.allbinary.TsUtil"] = TsUtil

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

local Displayable = java_lazy("javax.microedition.lcdui.Displayable")
local Form = java_lazy("javax.microedition.lcdui.Form")
local InvalidRecordIDException = java_lazy("javax.microedition.rms.InvalidRecordIDException")
local RecordStore = java_lazy("javax.microedition.rms.RecordStore")
local RecordStoreException = java_lazy("javax.microedition.rms.RecordStoreException")
local RecordStoreNotOpenException = java_lazy("javax.microedition.rms.RecordStoreNotOpenException")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")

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

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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

--J2SE
-- class table TsUtil is declared before the requires
TsUtil.__index = TsUtil
TsUtil.className = "TsUtil"
TsUtil.javaClassName = "org.allbinary.TsUtil"

function TsUtil._jinit(self)
    return self
end

function TsUtil.new()
    return TsUtil._jinit(setmetatable({}, TsUtil))
end


function TsUtil.getInstance()
        return TsUtil.instance_f
end


function TsUtil:longBitsToDouble(bits)
        return require("java.lang.Double").longBitsToDouble(bits)
end


function TsUtil:intBitsToFloat(bits)
        return require("java.lang.Float").intBitsToFloat(bits)
end


function TsUtil:hashCode(anyType)
        return require("allbinary_java").hash_code(anyType)
end


-- throws InterruptedException
function TsUtil:waitFor(any, timeoutMillis)
        local anyType = any
        require("java.lang.Thread").waitOn(anyType, timeoutMillis)
end


-- throws RecordStoreNotOpenException, InvalidRecordIDException, RecordStoreException
function TsUtil:getRecord(anyType, recordId)
        local recordStore = anyType
        local data = nil
        do -- synchronized (self)
            data = java_typed_array("B", java_new_array(0, recordStore:getRecordSize(recordId)))
            recordStore:getRecord(recordId, data, 0)
        end
        return (function() if (data.n or #data) < 1 then return NullUtil.getInstance().NULL_BYTE_ARRAY else return data end end)()
end


function TsUtil:compareTo(a, b)
        return ((a < b and -1) or (a > b and 1) or 0)
end


function TsUtil:equalIgnoreCase(a, b)
        return (string.lower(a) == string.lower(b))
end


function TsUtil:equalsNotstring(anyType, object2)
        return require("allbinary_java").equals(anyType, object2)
end


function TsUtil:getClassClassLoader(anyType)
        return require("java.lang.ClassLoader").getSystemClassLoader()
end


function TsUtil:toNumberFromChar(value)
        return require("allbinary_java").char_code(value)
end


function TsUtil:toNumber(value)
        return value
end


function TsUtil:getByteArray(string_)
        return {string.byte(string_, 1, -1)}
end


function TsUtil:isItemListener(owner)
        if java_instanceof(owner, Form) then
            return true
        else
            return false
        end
end


function TsUtil:gc()
        collectgarbage()
end

TsUtil.instance_f = TsUtil.new()

return TsUtil

