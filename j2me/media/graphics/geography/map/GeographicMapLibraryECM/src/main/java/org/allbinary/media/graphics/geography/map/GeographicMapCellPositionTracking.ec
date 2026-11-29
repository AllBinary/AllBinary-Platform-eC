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
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "GeographicMapCellType"
import "BasicGeographicMap"
import "GeographicMapCompositeInterface"
import "AllBinaryGameCanvasInterface"
import "AllBinaryLayer"

public class GeographicMapCellPositionTracking : JObject
{
public:
   GeographicMapCellPosition currentGeographicMapCellPosition;
   GeographicMapCellPosition previousGeographicMapCellPosition;
   GeographicMapCellPosition newGeographicMapCellPosition;
   GeographicMapCellType currentCellType;

   void jfields_GeographicMapCellPositionTracking()
   {
    this.currentGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.previousGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.newGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.currentCellType = (GeographicMapCellType_jclinit(), GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE);
   }
   GeographicMapCellPositionTracking jinit_GeographicMapCellPositionTracking_0()
   {
      jinit_JObject_0();
      jfields_GeographicMapCellPositionTracking();
      {
      }
      return this;
   }
   virtual GeographicMapCellType getCurrentOverCellType(BasicGeographicMap geographicMap)
   {
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.currentGeographicMapCellPosition;
        if (geographicMapCellPosition != this.previousGeographicMapCellPosition) {
            this.currentCellType = geographicMap.getCellTypeAt(geographicMapCellPosition);
        }
        return this.currentCellType;
   }
   virtual bool updateStart(JObject gameCanvasInterface, AllBinaryLayer layer)
   {
        if (gameCanvasInterface != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            JObject geographicMapCompositeInterface;
            BasicGeographicMap geographicMapInterface;
            geographicMapCompositeInterface = ((JObject)(((AllBinaryGameLayerManager)((void * (*)(void *))JR_method(gameCanvasInterface, "getLayerManager"))(gameCanvasInterface))));
            geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
            this.newGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP() + layer.getHalfWidth(), layer.getYP() + layer.getHalfHeight());
            if (this.newGeographicMapCellPosition != this.currentGeographicMapCellPosition) {
                this.currentGeographicMapCellPosition = this.newGeographicMapCellPosition;
                return true;
            }
        }
        return false;
   }
   virtual bool updateEnd()
   {
        if (this.currentGeographicMapCellPosition != this.previousGeographicMapCellPosition) {
            this.previousGeographicMapCellPosition = this.currentGeographicMapCellPosition;
            return true;
        }
        return false;
   }
   virtual GeographicMapCellPosition getPreviousGeographicMapCellPosition()
   {
        return this.previousGeographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getCurrentGeographicMapCellPosition()
   {
        return this.currentGeographicMapCellPosition;
   }
};


void GeographicMapCellPositionTracking_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


