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
-- package org.allbinary.media.graphics.geography.map

local GeographicMapCellHistory = {}
package.loaded["org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"] = GeographicMapCellHistory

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

local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BooleanFactory = java_lazy("org.allbinary.logic.java.bool.BooleanFactory")
local Animation = java_lazy("org.allbinary.animation.Animation")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local TextAnimation = java_lazy("org.allbinary.animation.text.TextAnimation")
local AllBinaryTiledLayer = java_lazy("org.allbinary.game.layer.AllBinaryTiledLayer")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local MyFontProcessor = java_lazy("org.allbinary.graphics.font.MyFontProcessor")
local UpdateMyFontInterface = java_lazy("org.allbinary.graphics.font.UpdateMyFontInterface")
local UpdateMyFontProcessor = java_lazy("org.allbinary.graphics.font.UpdateMyFontProcessor")
local BasicDecimal = java_lazy("org.allbinary.logic.math.BasicDecimal")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")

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

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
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

-- class table GeographicMapCellHistory is declared before the requires
GeographicMapCellHistory.__index = GeographicMapCellHistory
GeographicMapCellHistory.className = "GeographicMapCellHistory"
GeographicMapCellHistory.javaClassName = "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"
GeographicMapCellHistory.java_implements = " UpdateMyFontInterface "
GeographicMapCellHistory.java_interfaces = function() return {UpdateMyFontInterface} end

function GeographicMapCellHistory:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.booleanFactory_pGeographicMapCellHistory = BooleanFactory.getInstance()
    if self.list_pGeographicMapCellHistory == nil then self.list_pGeographicMapCellHistory = nil end
    if self.visitedList_pGeographicMapCellHistory == nil then self.visitedList_pGeographicMapCellHistory = nil end
    self.MISSED_INFO_pGeographicMapCellHistory = "Missed"
    self.animation_pGeographicMapCellHistory = TextAnimation.new(self.MISSED_INFO_pGeographicMapCellHistory, AnimationBehavior.getInstance())
    self.myFontProcessor_pGeographicMapCellHistory = UpdateMyFontProcessor.new(self)
    if self.totalVisited_pGeographicMapCellHistory == nil then self.totalVisited_pGeographicMapCellHistory = 0 end
    self.halfWidth_pGeographicMapCellHistory = 0
    self.fontHeight_pGeographicMapCellHistory = 0
    self.RED_pGeographicMapCellHistory = require("allbinary_java").number_value(BasicColorFactory.getInstance().RED, "intValue")
end


function GeographicMapCellHistory._jinit(self)
    GeographicMapCellHistory._init_fields(self)
        self.list_pGeographicMapCellHistory = BasicArrayListD.new()
        self.visitedList_pGeographicMapCellHistory = BasicArrayListD.new()
        self:init()
    return self
end

function GeographicMapCellHistory.new(...)
    local self = setmetatable({}, GeographicMapCellHistory)
    GeographicMapCellHistory._jinit(self, ...)
    return self
end


function GeographicMapCellHistory:updateMeasurement(graphics)
        local font = graphics:getFont()
        self.fontHeight_pGeographicMapCellHistory = font:getHeight()
        self.myFontProcessor_pGeographicMapCellHistory = MyFontProcessor.getInstance()
end


function GeographicMapCellHistory:getTotalVisited()
        return self.totalVisited_pGeographicMapCellHistory
end


function GeographicMapCellHistory:getTotalNotVisited()
        return self:getSize() - self.totalVisited_pGeographicMapCellHistory
end


function GeographicMapCellHistory:getSize()
        return self.list_pGeographicMapCellHistory:size()
end


function GeographicMapCellHistory:trackAll(list)
        local size = list:size()
        self.list_pGeographicMapCellHistory:ensureCapacity(size)
        self.visitedList_pGeographicMapCellHistory:ensureCapacity(size)
        local geographicMapCellPosition = nil
        for index = 0, size - 1 do
            geographicMapCellPosition = list:get(index)
            self:track(geographicMapCellPosition)
        end
end


function GeographicMapCellHistory:track(geographicMapCellPosition)
        if not (self.list_pGeographicMapCellHistory:contains(geographicMapCellPosition)) then
            self.list_pGeographicMapCellHistory:add(geographicMapCellPosition)
            self.visitedList_pGeographicMapCellHistory:add(self.booleanFactory_pGeographicMapCellHistory.FALSE)
        end
end


function GeographicMapCellHistory:getTracked()
        return self.list_pGeographicMapCellHistory
end


function GeographicMapCellHistory:getVisited()
        return self.visitedList_pGeographicMapCellHistory
end


function GeographicMapCellHistory:getAfterIfNotLast(geographicMapCellPosition)
        local localList = self.list_pGeographicMapCellHistory
        local index = localList:indexOf(geographicMapCellPosition)
        if localList:size() > index + 1 then
            return localList:get(index + 1)
        end
        return geographicMapCellPosition
end


function GeographicMapCellHistory:getFirstUnvisited()
        local localList = self.list_pGeographicMapCellHistory
        local localVisitedList = self.visitedList_pGeographicMapCellHistory
        local size = localVisitedList:size()
        local value = nil
        for index = 0, size - 1 do
            value = self.visitedList_pGeographicMapCellHistory:get(index)
            if rawequal(value, self.booleanFactory_pGeographicMapCellHistory.FALSE) then
                return localList:get(index)
            end
        end
        return localList:get(0)
end


function GeographicMapCellHistory:getFirstUnvisitedIndex()
        local localVisitedList = self.visitedList_pGeographicMapCellHistory
        local size = localVisitedList:size()
        local value = nil
        for index = 0, size - 1 do
            value = self.visitedList_pGeographicMapCellHistory:get(index)
            if rawequal(value, self.booleanFactory_pGeographicMapCellHistory.FALSE) then
                return index
            end
        end
        return 0
end


function GeographicMapCellHistory:getInPathButNotTracked(pathList)
        local inPathButNotTrackedList = BasicArrayListD.new()
        local localList = self.list_pGeographicMapCellHistory
        local size = pathList:size()
        local geographicMapCellPosition = nil
        for index = 0, size - 1 do
            geographicMapCellPosition = pathList:get(index)
            if not (localList:contains(geographicMapCellPosition)) then
                inPathButNotTrackedList:add(geographicMapCellPosition)
            end
        end
        return inPathButNotTrackedList
end


function GeographicMapCellHistory:isVisited(geographicMapCellPosition)
        local index = self.list_pGeographicMapCellHistory:indexOf(geographicMapCellPosition)
        if not rawequal(index, -1) then
            local value = self.visitedList_pGeographicMapCellHistory:get(index)
            if rawequal(value, self.booleanFactory_pGeographicMapCellHistory.TRUE) then
                return true
            end
        else
        end
        return false
end


function GeographicMapCellHistory:visit(geographicMapCellPosition)
        local index = self.list_pGeographicMapCellHistory:indexOf(geographicMapCellPosition)
        local value = nil
        if not rawequal(index, -1) then
            value = self.visitedList_pGeographicMapCellHistory:get(index)
            local TRUE = self.booleanFactory_pGeographicMapCellHistory.TRUE
            if not rawequal(value, TRUE) then
                self.visitedList_pGeographicMapCellHistory:set(index, TRUE)
                self.totalVisited_pGeographicMapCellHistory = self.totalVisited_pGeographicMapCellHistory + 1
                return true
            end
        else
        end
        return false
end


-- throws Exception
function GeographicMapCellHistory:isAllVisited()
        if rawequal(self.totalVisited_pGeographicMapCellHistory, self:getSize() - 1) then
            return true
        else
            return false
        end
end


-- throws Exception
function GeographicMapCellHistory:isAllVisited2()
        if rawequal(self.totalVisited_pGeographicMapCellHistory, self:getSize()) then
            return true
        else
            return false
        end
end


-- throws Exception
function GeographicMapCellHistory:isPortionVisited(basicDecimal)
        local size = self:getSize()
        local numberRequired = java_idiv(((((((size) << ((basicDecimal:getScaledFactor()) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)), java_int(basicDecimal:getUnscaled()))
        local numberNotVisited = self:getSize() - 1 - self.totalVisited_pGeographicMapCellHistory
        if size - numberNotVisited > numberRequired then
            return true
        else
            return false
        end
end


-- throws Exception
function GeographicMapCellHistory:reset()
        local localVisitedList = self.visitedList_pGeographicMapCellHistory
        local localFalseBoolean = self.booleanFactory_pGeographicMapCellHistory.FALSE
        local size = localVisitedList:size()
        for index = size - 1, 0, -1 do
            localVisitedList:set(index, localFalseBoolean)
        end
        self.totalVisited_pGeographicMapCellHistory = 0
end


function GeographicMapCellHistory:paintNotVisitedRelativeToPoint(graphics, tiledLayer, point)
        local x = point:getX() - tiledLayer:getXP()
        local y = point:getY() - tiledLayer:getYP()
        if rawequal(self.halfWidth_pGeographicMapCellHistory, 0) then
            self.halfWidth_pGeographicMapCellHistory = (((graphics:getFont():stringWidth(self.MISSED_INFO_pGeographicMapCellHistory)) // (1 << (1))))
        end
        local height = 2 * self.fontHeight_pGeographicMapCellHistory
        self.animation_pGeographicMapCellHistory:paintXY(graphics, x + self.halfWidth_pGeographicMapCellHistory, y + (height))
end


function GeographicMapCellHistory:paintNotVisited(graphics, geographicMapInterface)
        local try_ok, try_error, try_value = pcall(function()
            self.myFontProcessor_pGeographicMapCellHistory:process(graphics)
            graphics:setColor(self.RED_pGeographicMapCellHistory)
            local localVisitedList = self.visitedList_pGeographicMapCellHistory
            local size = localVisitedList:size()
            local geographicMapCellPosition = nil
            local isCellVisitedBoolean = nil
            do
                local index = size
                while (function() index = index - 1 return index end)() >= 0 do
                geographicMapCellPosition = self.list_pGeographicMapCellHistory:get(index)
                isCellVisitedBoolean = localVisitedList:get(index)
                if not (isCellVisitedBoolean) then
                    self:paintNotVisitedRelativeToPoint(graphics, geographicMapInterface:getAllBinaryTiledLayer(), geographicMapCellPosition:getPoint())
                end
                end
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            local commonStrings = CommonStrings.getInstance()
            self.logUtil:put(commonStrings.EXCEPTION, self, "paintNotVisited", e)
        end
end


function GeographicMapCellHistory:init()
        self.list_pGeographicMapCellHistory:clear()
        self.visitedList_pGeographicMapCellHistory:clear()
        self.totalVisited_pGeographicMapCellHistory = 0
end

GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = java_new_array(nil, 0)

return GeographicMapCellHistory

