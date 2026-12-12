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
-- package org.allbinary.emulator.device

local TrueTypeFontUtilBase = {}
package.loaded["org.allbinary.emulator.device.TrueTypeFontUtilBase"] = TrueTypeFontUtilBase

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
local AvianUtil = java_lazy("org.allbinary.AvianUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table TrueTypeFontUtilBase is declared before the requires
TrueTypeFontUtilBase.__index = TrueTypeFontUtilBase
TrueTypeFontUtilBase.className = "TrueTypeFontUtilBase"
TrueTypeFontUtilBase.javaClassName = "org.allbinary.emulator.device.TrueTypeFontUtilBase"

function TrueTypeFontUtilBase:_init_fields()
    if self.shortPattern == nil then self.shortPattern = nil end
    self.patternAsBytes = {jt = "B", 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-84) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-84) + 0x80 & 0xFF) - 0x80), 34, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-93) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-93) + 0x80 & 0xFF) - 0x80), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-82) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-82) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-87) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-87) + 0x80 & 0xFF) - 0x80)}
    self.pattern = string.char(table.unpack(self.patternAsBytes))
    self.charArray = {jt = "S", 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0}
    self._characterWidth = java_typed_array("I", java_new_array(0, #self.pattern))
    self.characterArray = java_new_array("\0", 1)
    self.size_f = #self.pattern
    self.lastCapIndex = ((string.find(self.pattern, "Z", 1, true) or 0) - 1)
    self.currentFont = Font.getDefaultFont()
    if self.scale == nil then self.scale = 0 end
    if self.CELLS_PER_ROW == nil then self.CELLS_PER_ROW = 0 end
    if self.fontSize == nil then self.fontSize = 0 end
    if self.baseCharWidth == nil then self.baseCharWidth = 0 end
    if self.cellSize == nil then self.cellSize = 0 end
    if self.textureSize == nil then self.textureSize = 0 end
    if self.actualCellsPerRow == nil then self.actualCellsPerRow = 0 end
end


function TrueTypeFontUtilBase._jinit(self, scale)
    TrueTypeFontUtilBase._init_fields(self)
        local shortPattern = StringUtil.getInstance().EMPTY_STRING
        if AvianUtil.isAvian() then
            local shortPatterAsByteArray = {jt = "B", 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-84) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-84) + 0x80 & 0xFF) - 0x80), 34, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-93) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-93) + 0x80 & 0xFF) - 0x80), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-82) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-82) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-87) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-87) + 0x80 & 0xFF) - 0x80)}
            shortPattern = string.char(table.unpack(shortPatterAsByteArray))
        else
            local shortPatterAsByteArray = {jt = "B", 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-84) + 0x80 & 0xFF) - 0x80), 34, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-93) + 0x80 & 0xFF) - 0x80), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-82) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-87) + 0x80 & 0xFF) - 0x80)}
            shortPattern = string.char(table.unpack(shortPatterAsByteArray))
        end
        self.shortPattern = shortPattern
        self.scale = scale
        self.CELLS_PER_ROW = 16
        self.fontSize = (20 + 6) * self.scale
        self.baseCharWidth = self.fontSize + (6 * self.scale)
        self.cellSize = self.fontSize + (6 * self.scale)
        self.textureSize = self:getAsTextureSize(self.CELLS_PER_ROW * self.cellSize)
        self.actualCellsPerRow = java_idiv(self.textureSize, self.cellSize)
    return self
end

function TrueTypeFontUtilBase.new(...)
    local self = setmetatable({}, TrueTypeFontUtilBase)
    TrueTypeFontUtilBase._jinit(self, ...)
    return self
end


function TrueTypeFontUtilBase:getAsTextureSize(textureSize)
        if textureSize <= 64 then
            textureSize = 64
        elseif textureSize <= 128 then
            textureSize = 128
        elseif textureSize <= 256 then
            textureSize = 256
        elseif textureSize <= 512 then
            textureSize = 512
        elseif textureSize <= 1024 then
            textureSize = 1024
        end
        return textureSize
end


function TrueTypeFontUtilBase:getCellSize(cellSize)
        if cellSize <= 16 then
            cellSize = 16
        elseif cellSize <= 32 then
            cellSize = 32
        elseif cellSize <= 64 then
            cellSize = 64
        elseif cellSize <= 128 then
            cellSize = 128
        elseif cellSize <= 256 then
            cellSize = 256
        end
        return cellSize
end


function TrueTypeFontUtilBase:getYOffset()
        return ((self.scale - 1) * self.cellSize)
end

return TrueTypeFontUtilBase

