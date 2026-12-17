/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.geological.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellPositionFactoryInterface"
import "AllBinaryTiledLayer"
import "MyRandomFactory"
import "GeologicalGeographicMapCellPosition"
import "GeologicalResource"
import "GeographicMapCellPosition"
import "BasicGeographicMap"

public class GeologicalGeographicMapCellPositionFactory : JObject
{
public:
   int * resourcePerMapCellType;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapCellPositionFactoryInterface") || JObject::jimplements(jname);
   }
   GeologicalGeographicMapCellPositionFactory jinit_GeologicalGeographicMapCellPositionFactory_1(int * resourcePerMapCellType)
   {
      jinit_JObject_0();
      {
        this.resourcePerMapCellType = resourcePerMapCellType;
      }
      return this;
   }
   virtual GeographicMapCellPosition getInstance7(BasicGeographicMap geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height)
   {
      MyRandomFactory jtemp1;
        AllBinaryTiledLayer tiledLayer;
        int resources;
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        jtemp1 = MyRandomFactory_getInstance();
        resources = this.resourcePerMapCellType[JR_index((void *)(this.resourcePerMapCellType), tiledLayer.getCell(i_column, i_row))] + jtemp1.getAbsoluteNextInt(1000);
        return (GeologicalGeographicMapCellPosition { }).jinit_GeologicalGeographicMapCellPosition_7(i_column, i_row, columns, rows, width, height, (GeologicalResource { }).jinit_GeologicalResource_1(resources));
   }
};


void GeologicalGeographicMapCellPositionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


