/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellPositionAreaInterface"
import "GeographicMapCellPosition"
import "BasicArrayList"
import "BasicGeographicMap"

public class GeographicMapCellPositionAreaBase : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapCellPositionAreaInterface") || JObject::jimplements(jname);
   }

   GeographicMapCellPositionAreaBase jinit_GeographicMapCellPositionAreaBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getOccupyingGeographicMapCellPositionList()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void update(BasicGeographicMap geographicMapInterface)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

GeographicMapCellPositionAreaBase GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE;

void GeographicMapCellPositionAreaBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = (GeographicMapCellPositionAreaBase { }).jinit_GeographicMapCellPositionAreaBase_0();
}


