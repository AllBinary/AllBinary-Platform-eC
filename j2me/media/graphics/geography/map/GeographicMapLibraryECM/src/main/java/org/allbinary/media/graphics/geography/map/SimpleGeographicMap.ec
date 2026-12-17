/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "AllBinaryTiledLayer"
import "BasicColorFactory"
import "BasicColor"
import "GeographicMapCellTypeFactory"
import "GeographicMapCellType"
import "GeographicMapCellPosition"

public class SimpleGeographicMap : JObject
{
public:
   CommonStrings commonStrings;
   Integer id;
   JString name;
   int * cellTypeIdToGeographicMapCellType;
   AllBinaryTiledLayer tiledLayer;
   BasicColor foregroundBasicColor;
   BasicColor backgroundBasicColor;
   GeographicMapCellTypeFactory geographicMapCellTypeFactory;

   void jfields_SimpleGeographicMap()
   {
      BasicColorFactory jtemp1;
      BasicColorFactory jtemp2;
    this.commonStrings = CommonStrings_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.foregroundBasicColor = jtemp1.NULL_COLOR;
    jtemp2 = BasicColorFactory_getInstance();
    this.backgroundBasicColor = jtemp2.NULL_COLOR;
    this.geographicMapCellTypeFactory = GeographicMapCellTypeFactory_getInstance();
   }
   SimpleGeographicMap jinit_SimpleGeographicMap_6(Integer id, JString name, int * cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor)
   {
      jinit_JObject_0();
      jfields_SimpleGeographicMap();
      {
        this.id = id;
        this.name = name;
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType;
        this.tiledLayer = tiledLayer;
        this.setBackgroundBasicColor(backgroundBasicColor);
        this.setForegroundBasicColor(foregroundBasicColor);
      }
      return this;
   }
   virtual Integer getId()
   {
        return this.id;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void reset()
   {
   }
   virtual AllBinaryTiledLayer getAllBinaryTiledLayer()
   {
        return this.tiledLayer;
   }
   virtual GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
   {
        int i_column;
        int i_row;
        int cellTypeId;
        i_column = cellPosition.getColumn();
        i_row = cellPosition.getRow();
        cellTypeId = this.tiledLayer.getCell(i_column, i_row);
        if (cellTypeId < 0) {
            cellTypeId = this.tiledLayer.getAnimatedTile(cellTypeId);
        }
        return this.geographicMapCellTypeFactory.get_(this.cellTypeIdToGeographicMapCellType[JR_index((void *)(this.cellTypeIdToGeographicMapCellType), cellTypeId)]);
   }
   virtual int getCellTypeFromMapCellTypeInt(int cellTypeId)
   {
        return this.cellTypeIdToGeographicMapCellType[JR_index((void *)(this.cellTypeIdToGeographicMapCellType), cellTypeId)];
   }
   virtual BasicColor getForegroundBasicColor()
   {
        return this.foregroundBasicColor;
   }
   void setForegroundBasicColor(BasicColor foregroundBasicColor)
   {
        this.foregroundBasicColor = foregroundBasicColor;
   }
   virtual BasicColor getBackgroundBasicColor()
   {
        return this.backgroundBasicColor;
   }
   void setBackgroundBasicColor(BasicColor backgroundBasicColor)
   {
        this.backgroundBasicColor = backgroundBasicColor;
   }
};


void SimpleGeographicMap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


