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
// package org.allbinary.media.graphics.geography.pathfinding
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"

public class GeographicMapCellPathHistoryInfo : JObject
{
public:
   GeographicMapCellPosition previousGeographicMapCellPosition;
   GeographicMapCellPosition previousOnPathGeographicMapCellPosition;
   GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition;
   GeographicMapCellPosition nextOnPathGeographicMapCellPosition;
   GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition;

   void jfields_GeographicMapCellPathHistoryInfo()
   {
    this.previousGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.previousOnPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.nextUnvisitedOnPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.nextOnPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.nextChosenOnPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }

   GeographicMapCellPathHistoryInfo jinit_GeographicMapCellPathHistoryInfo_0()
   {
      jinit_JObject_0();
      jfields_GeographicMapCellPathHistoryInfo();
      return this;
   }
   virtual GeographicMapCellPosition getPreviousGeographicMapCellPosition()
   {
        return this.previousGeographicMapCellPosition;
   }
   virtual void setPreviousGeographicMapCellPosition(GeographicMapCellPosition previousGeographicMapCellPosition)
   {
        this.previousGeographicMapCellPosition = previousGeographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getPreviousOnPathGeographicMapCellPosition()
   {
        return this.previousOnPathGeographicMapCellPosition;
   }
   virtual void setPreviousOnPathGeographicMapCellPosition(GeographicMapCellPosition previousOnPathGeographicMapCellPosition)
   {
        this.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getNextUnvisitedOnPathGeographicMapCellPosition()
   {
        return this.nextUnvisitedOnPathGeographicMapCellPosition;
   }
   virtual void setNextUnvisitedOnPathGeographicMapCellPosition(GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition)
   {
        this.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getNextOnPathGeographicMapCellPosition()
   {
        return this.nextOnPathGeographicMapCellPosition;
   }
   virtual void setNextOnPathGeographicMapCellPosition(GeographicMapCellPosition nextOnPathGeographicMapCellPosition)
   {
        this.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getNextChosenOnPathGeographicMapCellPosition()
   {
        return this.nextChosenOnPathGeographicMapCellPosition;
   }
   virtual void setNextChosenOnPathGeographicMapCellPosition(GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition)
   {
        this.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition;
   }
};


void GeographicMapCellPathHistoryInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


