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
// package org.allbinary.game.behavior.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"
import "Direction"
import "BasicGeographicMap"
import "GeographicMapCellPosition"
import "BasicTopViewGeographicMapCellTypeFactory"
import "GeographicMapCellType"

public class TopViewCharacterBehavior : JObject
{
public:

   TopViewCharacterBehavior jinit_TopViewCharacterBehavior_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void terrainEvent(AllBinaryLayer layer, Direction direction, int x, int y, BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellPosition geographicMapCellPosition)
   {
   }
   virtual void terrainMove(AllBinaryLayer layer, BasicGeographicMap * geographicMapInterfaceArray, int x, int y)
   {
   }
   virtual bool hasSolidBlock(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray)
   {
      BasicGeographicMap jtemp1;
        int size;
        BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory;
        size = JR_len(geographicMapInterfaceArray);
        basicTopViewGeographicMapCellTypeFactory = null;
        { int index; for (index = 0; index < size; index++) {
            jtemp1 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), index)];
            basicTopViewGeographicMapCellTypeFactory = ((BasicTopViewGeographicMapCellTypeFactory)(jtemp1.getGeographicMapCellTypeFactory()));
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), index)])) {
                return true;
            }
        } }
        return false;
   }
};


void TopViewCharacterBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


