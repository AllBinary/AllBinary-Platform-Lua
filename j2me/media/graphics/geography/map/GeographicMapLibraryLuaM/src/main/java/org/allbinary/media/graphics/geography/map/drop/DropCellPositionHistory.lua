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
-- package org.allbinary.media.graphics.geography.map.drop

local DropCellPositionHistory = {}
package.loaded["org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"] = DropCellPositionHistory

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

local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local CellPosition = java_lazy("org.allbinary.graphics.CellPosition")
local CellPositionFactory = java_lazy("org.allbinary.graphics.CellPositionFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")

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

-- class table DropCellPositionHistory is declared before the requires
DropCellPositionHistory.__index = DropCellPositionHistory
DropCellPositionHistory.className = "DropCellPositionHistory"
DropCellPositionHistory.javaClassName = "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"

function DropCellPositionHistory:_init_fields()
    self.cellPositionFactory_pDropCellPositionHistory = CellPositionFactory.getInstance()
    self.positionList_pDropCellPositionHistory = BasicArrayListD.new()
    self.layerList_pDropCellPositionHistory = BasicArrayListD.new()
end

function DropCellPositionHistory._jinit(self)
    DropCellPositionHistory._init_fields(self)
    return self
end

function DropCellPositionHistory.new()
    return DropCellPositionHistory._jinit(setmetatable({}, DropCellPositionHistory))
end


function DropCellPositionHistory.getInstance()
        return DropCellPositionHistory.SINGLETON
end


function DropCellPositionHistory:add(cellPosition, layerInterface)
        self.positionList_pDropCellPositionHistory:add(cellPosition)
        self.layerList_pDropCellPositionHistory:add(layerInterface)
end


function DropCellPositionHistory:addAll(list, layerInterface)
        for index = list:size() - 1, 0, -1 do
            self:add(list:get(index), layerInterface)
        end
end


function DropCellPositionHistory:remove(cellPosition)
        local index = self.positionList_pDropCellPositionHistory:indexOf(cellPosition)
        if index >= 0 then
            self.positionList_pDropCellPositionHistory:removeAt(index)
            self.layerList_pDropCellPositionHistory:removeAt(index)
        end
end


function DropCellPositionHistory:removeAll(layerInterface)
        local index = 0
        while not rawequal(index, -1) do
            index = self.layerList_pDropCellPositionHistory:indexOf(layerInterface)
            if index >= 0 then
                self.positionList_pDropCellPositionHistory:removeAt(index)
                self.layerList_pDropCellPositionHistory:removeAt(index)
            end
        end
end


function DropCellPositionHistory:clear()
        self.positionList_pDropCellPositionHistory:clear()
        self.layerList_pDropCellPositionHistory:clear()
end


function DropCellPositionHistory:isCellPositionWithDrop(cellPosition)
        return self.positionList_pDropCellPositionHistory:contains(cellPosition)
end


function DropCellPositionHistory:anyCellPositionWithDrop(list)
        for index = list:size() - 1, 0, -1 do
            if self:isCellPositionWithDrop(list:get(index)) then
                return true
            end
        end
        return false
end


function DropCellPositionHistory:getCellPositionWithDrop(list)
        local cellPosition = nil
        for index = list:size() - 1, 0, -1 do
            cellPosition = list:get(index)
            if self:isCellPositionWithDrop(cellPosition) then
                return cellPosition
            end
        end
        return self.cellPositionFactory_pDropCellPositionHistory.NONE
end


function DropCellPositionHistory:getLayerInterface(cellPosition)
        local index = self.positionList_pDropCellPositionHistory:indexOf(cellPosition)
        if index >= 0 then
            return self.layerList_pDropCellPositionHistory:get(index)
        else
            return AllBinaryLayer.NULL_ALLBINARY_LAYER
        end
end

DropCellPositionHistory.SINGLETON = DropCellPositionHistory.new()

return DropCellPositionHistory

