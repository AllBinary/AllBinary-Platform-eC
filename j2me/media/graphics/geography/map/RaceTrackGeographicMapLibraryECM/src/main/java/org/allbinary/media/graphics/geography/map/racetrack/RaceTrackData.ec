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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullImage"
import "Image"
import "NullUtil"
import "CellPosition"

public class RaceTrackData : JObject
{
public:
   Image tileSetImage;
   Image miniTileSetImage;
   int cellWidth;
   int cellHeight;
   int miniCellWidth;
   int miniCellHeight;
   int * * mapArray;
   int * cellTypeIdToGeographicMapCellTypeArray;
   CellPosition * NO_OVER_PASSES_ARRAY;
   CellPosition * overPassGeographicMapCellPositionArray;
   Integer id;

   void jfields_RaceTrackData()
   {
      NullUtil jtemp1;
      NullUtil jtemp2;
    this.tileSetImage = (NullImage_jclinit(), NullImage_NULL_IMAGE);
    this.miniTileSetImage = (NullImage_jclinit(), NullImage_NULL_IMAGE);
    this.cellWidth = 0;
    this.cellHeight = 0;
    this.miniCellWidth = 0;
    this.miniCellHeight = 0;
    jtemp1 = NullUtil_getInstance();
    this.mapArray = jtemp1.NULL_INT_ARRAY_ARRAY;
    jtemp2 = NullUtil_getInstance();
    this.cellTypeIdToGeographicMapCellTypeArray = jtemp2.NULL_INT_ARRAY;
    this.NO_OVER_PASSES_ARRAY = ((CellPosition *) JR_newArray(sizeof(CellPosition), 0));
    this.overPassGeographicMapCellPositionArray = this.NO_OVER_PASSES_ARRAY;
   }
   RaceTrackData jinit_RaceTrackData_7(Integer id, int cellWidth, int cellHeight, int miniCellWidth, int miniCellHeight, int * cellTypeIdToGeographicMapCellTypeArray, int * * mapArray)
   {
      jinit_JObject_0();
      jfields_RaceTrackData();
      {
        this.id = id;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.miniCellWidth = miniCellWidth;
        this.miniCellHeight = miniCellHeight;
        this.mapArray = mapArray;
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
      }
      return this;
   }
   virtual void setMapArray(int * * mapArray)
   {
        this.mapArray = mapArray;
   }
   virtual int * * getMapArray()
   {
        return this.mapArray;
   }
   virtual void setCellTypeIdToGeographicMapCellTypeArray(int * cellTypeIdToGeographicMapCellTypeArray)
   {
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
   }
   virtual int * getCellTypeIdToGeographicMapCellTypeArray()
   {
        return this.cellTypeIdToGeographicMapCellTypeArray;
   }
   void setCellWidth(int cellWidth)
   {
        this.cellWidth = cellWidth;
   }
   virtual int getCellWidth()
   {
        return this.cellWidth;
   }
   void setCellHeight(int cellHeight)
   {
        this.cellHeight = cellHeight;
   }
   virtual int getCellHeight()
   {
        return this.cellHeight;
   }
   virtual CellPosition * getOverPassGeographicMapCellPositionArray()
   {
        return this.overPassGeographicMapCellPositionArray;
   }
   virtual void setOverPassGeographicMapCellPositionArray(CellPosition * overPassGeographicMapCellPositionArray)
   {
        this.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray;
   }
   virtual Image getTileSetImage()
   {
        return this.tileSetImage;
   }
   virtual void setTileSetImage(Image tileSetImage)
   {
        this.tileSetImage = tileSetImage;
   }
   virtual Image getMiniTileSetImage()
   {
        return this.miniTileSetImage;
   }
   virtual void setMiniTileSetImage(Image miniTileSetImage)
   {
        this.miniTileSetImage = miniTileSetImage;
   }
   virtual int getMiniCellWidth()
   {
        return this.miniCellWidth;
   }
   virtual void setMiniCellWidth(int miniCellWidth)
   {
        this.miniCellWidth = miniCellWidth;
   }
   virtual int getMiniCellHeight()
   {
        return this.miniCellHeight;
   }
   virtual void setMiniCellHeight(int miniCellHeight)
   {
        this.miniCellHeight = miniCellHeight;
   }
   virtual void setId(Integer id)
   {
        this.id = id;
   }
   virtual Integer getId()
   {
        return this.id;
   }
};


void RaceTrackData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


