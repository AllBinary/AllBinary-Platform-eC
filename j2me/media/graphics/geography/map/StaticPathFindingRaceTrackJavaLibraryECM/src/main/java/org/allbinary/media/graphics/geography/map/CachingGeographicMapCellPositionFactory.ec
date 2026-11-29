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
import "BasicGeographicMapCellPositionFactory"
import "BasicGeographicMap"
import "GeographicMapCellPositionFactory"
import "ABHashtable"
import "CellPosition"
import "GeographicMapCellPosition"

public class CachingGeographicMapCellPositionFactory : BasicGeographicMapCellPositionFactory
{
public:
   CachingGeographicMapCellPositionFactory jinit_CachingGeographicMapCellPositionFactory_1(BasicGeographicMap geographicMapInterface)
   {
      {
        jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface);
      }
      return this;
   }
   virtual GeographicMapCellPosition createInstance(int i_column, int i_row, int width, int height)
   {
        ABHashtable hashtable;
        JString cellPositionKey;
        JObject cellPositionCanBeNull;
        hashtable = GeographicMapCellPositionFactory_getHashtable();
        cellPositionKey = CellPosition_toStringColRow(i_column, i_row);
        cellPositionCanBeNull = hashtable.get_(cellPositionKey);
        if (cellPositionCanBeNull == null) {
            cellPositionCanBeNull = ((GeographicMapCellPosition)((void * (*)(void *, void *, int, int, int, int, int, int))JR_method(this.geographicMapCellPositionFactoryInterface, "getInstance7"))(this.geographicMapCellPositionFactoryInterface, this.geographicMapInterface, i_column, i_row, this.getColumns(), this.getRows(), width, height));
            this.geographicMapCellPositionArray[i_row][i_column] = ((GeographicMapCellPosition)(cellPositionCanBeNull));
            hashtable.put_2_ObjectObject(cellPositionKey, cellPositionCanBeNull);
        }
        return ((GeographicMapCellPosition)(cellPositionCanBeNull));
   }
};


void CachingGeographicMapCellPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


