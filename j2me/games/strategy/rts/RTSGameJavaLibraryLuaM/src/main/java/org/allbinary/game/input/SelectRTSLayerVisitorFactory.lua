-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2003 AllBinary 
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
-- package org.allbinary.game.input

local SelectRTSLayerVisitorFactory = {}
package.loaded["org.allbinary.game.input.SelectRTSLayerVisitorFactory"] = SelectRTSLayerVisitorFactory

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

local Visitor = java_lazy("org.allbinary.logic.util.visitor.Visitor")
local SelectRTSLayerVisitorFactoryInterface = require("org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface")
local SelectRTSLayerVisitor = java_lazy("org.allbinary.game.input.SelectRTSLayerVisitor")
local SelectedRTSLayersPlayerGameInput = java_lazy("org.allbinary.game.input.SelectedRTSLayersPlayerGameInput")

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

-- class table SelectRTSLayerVisitorFactory is declared before the requires
SelectRTSLayerVisitorFactory.__index = SelectRTSLayerVisitorFactory
SelectRTSLayerVisitorFactory.className = "SelectRTSLayerVisitorFactory"
SelectRTSLayerVisitorFactory.javaClassName = "org.allbinary.game.input.SelectRTSLayerVisitorFactory"
SelectRTSLayerVisitorFactory.java_implements = " SelectRTSLayerVisitorFactoryInterface "
SelectRTSLayerVisitorFactory.java_interfaces = function() return {SelectRTSLayerVisitorFactoryInterface} end


function SelectRTSLayerVisitorFactory.getInstance()
        return SelectRTSLayerVisitorFactory.instance_f
end


function SelectRTSLayerVisitorFactory._jinit(self)
    return self
end

function SelectRTSLayerVisitorFactory.new(...)
    local self = setmetatable({}, SelectRTSLayerVisitorFactory)
    SelectRTSLayerVisitorFactory._jinit(self, ...)
    return self
end


function SelectRTSLayerVisitorFactory:create(selectedRTSLayersPlayerGameInput)
        return SelectRTSLayerVisitor.new()
end

SelectRTSLayerVisitorFactory.instance_f = SelectRTSLayerVisitorFactory.new()

return SelectRTSLayerVisitorFactory

