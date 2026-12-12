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
-- package org.allbinary.graphics.displayable.command

local MyCommandsFactory = {}
package.loaded["org.allbinary.graphics.displayable.command.MyCommandsFactory"] = MyCommandsFactory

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

local Command = java_lazy("javax.microedition.lcdui.Command")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table MyCommandsFactory is declared before the requires
MyCommandsFactory.__index = MyCommandsFactory
MyCommandsFactory.className = "MyCommandsFactory"
MyCommandsFactory.javaClassName = "org.allbinary.graphics.displayable.command.MyCommandsFactory"

function MyCommandsFactory:_init_fields()
    self.NO_COMMAND = Command.new(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, -1, -1)
    self.GAUGE_CHANGE = Command.new("GAUGE_CHANGE", StringUtil.getInstance().EMPTY_STRING, Command.ITEM, 1)
    self.SET_DISPLAYABLE = Command.new("Display", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
    self.PAUSE_COMMAND = Command.new("Pause", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0)
    self.RESUME_COMMAND = Command.new("Resume", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0)
end


function MyCommandsFactory.getInstance()
        return MyCommandsFactory.instance_f
end


function MyCommandsFactory._jinit(self)
    MyCommandsFactory._init_fields(self)
    return self
end

function MyCommandsFactory.new(...)
    local self = setmetatable({}, MyCommandsFactory)
    MyCommandsFactory._jinit(self, ...)
    return self
end

MyCommandsFactory.instance_f = MyCommandsFactory.new()

return MyCommandsFactory

