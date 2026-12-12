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
-- package org.allbinary.game.score

local HighScoresCanvasChangeLevelInputProcessorFactory = {}
package.loaded["org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory"] = HighScoresCanvasChangeLevelInputProcessorFactory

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

local HighScoresCanvas = java_lazy("org.allbinary.game.score.displayable.HighScoresCanvas")
local HighScoresCanvasInputProcessorFactoryInterface = require("org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface")
local HighScoresCanvasInputProcessor = java_lazy("org.allbinary.game.score.HighScoresCanvasInputProcessor")
local HighScoresCanvasLevelChangeInputProcessor = java_lazy("org.allbinary.game.score.HighScoresCanvasLevelChangeInputProcessor")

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

-- class table HighScoresCanvasChangeLevelInputProcessorFactory is declared before the requires
HighScoresCanvasChangeLevelInputProcessorFactory.__index = HighScoresCanvasChangeLevelInputProcessorFactory
HighScoresCanvasChangeLevelInputProcessorFactory.className = "HighScoresCanvasChangeLevelInputProcessorFactory"
HighScoresCanvasChangeLevelInputProcessorFactory.javaClassName = "org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory"
HighScoresCanvasChangeLevelInputProcessorFactory.java_implements = " HighScoresCanvasInputProcessorFactoryInterface "
HighScoresCanvasChangeLevelInputProcessorFactory.java_interfaces = function() return {HighScoresCanvasInputProcessorFactoryInterface} end

function HighScoresCanvasChangeLevelInputProcessorFactory._jinit(self)
    return self
end

function HighScoresCanvasChangeLevelInputProcessorFactory.new()
    return HighScoresCanvasChangeLevelInputProcessorFactory._jinit(setmetatable({}, HighScoresCanvasChangeLevelInputProcessorFactory))
end


function HighScoresCanvasChangeLevelInputProcessorFactory:getInstance(highScoresCanvas)
        return HighScoresCanvasLevelChangeInputProcessor.new(highScoresCanvas)
end

return HighScoresCanvasChangeLevelInputProcessorFactory

