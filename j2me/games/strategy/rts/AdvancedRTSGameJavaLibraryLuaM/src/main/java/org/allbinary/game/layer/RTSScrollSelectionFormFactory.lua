-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2006 AllBinary 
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
-- package org.allbinary.game.layer

local RTSScrollSelectionFormFactory = {}
package.loaded["org.allbinary.game.layer.RTSScrollSelectionFormFactory"] = RTSScrollSelectionFormFactory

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

local ABCustomItem = java_lazy("org.allbinary.graphics.form.item.ABCustomItem")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local DisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.DisplayInfoSingleton")
local FormTypeFactory = java_lazy("org.allbinary.graphics.form.FormTypeFactory")
local MultipleScrollSelectionHorizontalForm = java_lazy("org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm")
local ScrollSelectionForm = java_lazy("org.allbinary.graphics.form.ScrollSelectionForm")
local CommonButtons = java_lazy("org.allbinary.input.motion.button.CommonButtons")
local TouchButtonLocationHelper = java_lazy("org.allbinary.input.motion.button.TouchButtonLocationHelper")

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

-- class table RTSScrollSelectionFormFactory is declared before the requires
RTSScrollSelectionFormFactory.__index = RTSScrollSelectionFormFactory
RTSScrollSelectionFormFactory.className = "RTSScrollSelectionFormFactory"
RTSScrollSelectionFormFactory.javaClassName = "org.allbinary.game.layer.RTSScrollSelectionFormFactory"

function RTSScrollSelectionFormFactory._jinit(self)
    return self
end

function RTSScrollSelectionFormFactory.new()
    return RTSScrollSelectionFormFactory._jinit(setmetatable({}, RTSScrollSelectionFormFactory))
end


-- throws Exception
function RTSScrollSelectionFormFactory.getInstance(formLabel, items)
        local basicColorFactory = BasicColorFactory.getInstance()
        local touchButtonLocationHelper = TouchButtonLocationHelper.new()
        local displayInfo = DisplayInfoSingleton.getInstance()
        local menuX = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + touchButtonLocationHelper:getColumnsRemainderHalf()
        local width = displayInfo:getLastWidth() - (menuX * 2)
        local menuRectangle = Rectangle.new(PointFactory.getInstance():createXY(menuX, 16), width, CommonButtons.getInstance().STANDARD_BUTTON_SIZE)
        return MultipleScrollSelectionHorizontalForm.createForm(formLabel, items, menuRectangle, FormTypeFactory.getInstance().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE)
end

return RTSScrollSelectionFormFactory

