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
import "GeographicMapCellPositionFactoryInterface"
import "GeographicMapCellPosition"
import "BasicGeographicMap"

public class SimpleGeographicMapCellPositionFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapCellPositionFactoryInterface") || JObject::jimplements(jname);
   }

   SimpleGeographicMapCellPositionFactory jinit_SimpleGeographicMapCellPositionFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual GeographicMapCellPosition getInstance7(BasicGeographicMap geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height)
   {
        return (GeographicMapCellPosition { }).jinit_GeographicMapCellPosition_6(i_column, i_row, columns, rows, width, height);
   }
};

GeographicMapCellPosition SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION;

void SimpleGeographicMapCellPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION = (GeographicMapCellPosition { }).jinit_GeographicMapCellPosition_6(-1, -1, -1, -1, -1, -1);
}


