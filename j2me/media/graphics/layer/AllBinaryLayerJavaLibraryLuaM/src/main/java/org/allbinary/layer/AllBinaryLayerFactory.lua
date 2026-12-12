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
-- package org.allbinary.layer

local AllBinaryLayerFactory = {}
package.loaded["org.allbinary.layer.AllBinaryLayerFactory"] = AllBinaryLayerFactory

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

local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local ViewPosition = java_lazy("org.allbinary.view.ViewPosition")
local AllBinaryLayerFactoryInterface = require("org.allbinary.layer.AllBinaryLayerFactoryInterface")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")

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

-- class table AllBinaryLayerFactory is declared before the requires
AllBinaryLayerFactory.__index = AllBinaryLayerFactory
AllBinaryLayerFactory.className = "AllBinaryLayerFactory"
AllBinaryLayerFactory.javaClassName = "org.allbinary.layer.AllBinaryLayerFactory"
AllBinaryLayerFactory.java_implements = " AllBinaryLayerFactoryInterface "
AllBinaryLayerFactory.java_interfaces = function() return {AllBinaryLayerFactoryInterface} end

function AllBinaryLayerFactory:_init_fields()
    if self.rectangle == nil then self.rectangle = nil end
end


function AllBinaryLayerFactory._jinit(self, rectangle)
    AllBinaryLayerFactory._init_fields(self)
        self.rectangle = rectangle
    return self
end

function AllBinaryLayerFactory.new(...)
    local self = setmetatable({}, AllBinaryLayerFactory)
    AllBinaryLayerFactory._jinit(self, ...)
    return self
end


function AllBinaryLayerFactory:getInstance()
        return AllBinaryLayer.new(StringUtil.getInstance().EMPTY_STRING, self.rectangle, ViewPosition.getInstanceD())
end

return AllBinaryLayerFactory

