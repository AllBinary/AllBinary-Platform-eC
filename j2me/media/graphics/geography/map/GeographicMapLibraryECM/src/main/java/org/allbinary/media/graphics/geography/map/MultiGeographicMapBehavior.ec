/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "GeographicMapCellType"
import "BasicGeographicMap"
import "GeographicMapCellPosition"

public class MultiGeographicMapBehavior : JObject
{
public:

   MultiGeographicMapBehavior jinit_MultiGeographicMapBehavior_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual GeographicMapCellType * getCellTypeAt(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
   {
      int jtemp1;
        int size;
        GeographicMapCellType cellType;
        size = JR_len(geographicMapInterfaceArray);
        cellType = (GeographicMapCellType_jclinit(), GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE);
        index--; jtemp1 = index;
        { int index; for (index = size; jtemp1 >= 0; ) {
            cellType = geographicMapInterfaceArray[index].getCellTypeAt(geographicMapCellPosition);
            geographicMapCellTypeArray[index] = cellType;
        } }
        return geographicMapCellTypeArray;
   }
};


void MultiGeographicMapBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


