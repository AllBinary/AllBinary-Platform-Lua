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
-- package org.allbinary.game.graphics.hud

local BasicHudFactory = {}
package.loaded["org.allbinary.game.graphics.hud.BasicHudFactory"] = BasicHudFactory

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

-- class table BasicHudFactory is declared before the requires
BasicHudFactory.__index = BasicHudFactory
BasicHudFactory.className = "BasicHudFactory"
BasicHudFactory.javaClassName = "org.allbinary.game.graphics.hud.BasicHudFactory"

function BasicHudFactory:_init_fields()
    self.DIRECTION_EXCEPTION = "Only Horizontal Direction is Allowed Currently"
    self.VERTICAL = 0
    self.HORIZONTAL = 1
    self.BOTTOMLEFT = 0
    self.BOTTOMRIGHT = 1
    self.TOPLEFT = 2
    self.TOPRIGHT = 3
    self.BOTTOMCENTER = 4
    self.TOPCENTER = 5
    self.ABSOLUTE = 6
end


function BasicHudFactory.getInstance()
        return BasicHudFactory.instance_f
end


function BasicHudFactory._jinit(self)
    BasicHudFactory._init_fields(self)
    return self
end

function BasicHudFactory.new(...)
    local self = setmetatable({}, BasicHudFactory)
    BasicHudFactory._jinit(self, ...)
    return self
end

BasicHudFactory.instance_f = BasicHudFactory.new()

return BasicHudFactory

