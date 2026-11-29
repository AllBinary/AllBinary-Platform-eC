/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
import "GeographicMapCellPosition"
import "GeologicalResource"

public class GeologicalGeographicMapCellPosition : GeographicMapCellPosition
{
public:
   GeologicalResource geologicalResource;
   GeologicalGeographicMapCellPosition jinit_GeologicalGeographicMapCellPosition_7(int column, int row, int columns, int rows, int width, int height, GeologicalResource geologicalResource)
   {
      {
        jinit_GeographicMapCellPosition_6(column, row, columns, rows, width, height);
        this.geologicalResource = geologicalResource;
      }
      return this;
   }
   virtual GeologicalResource getGeologicalResource()
   {
        return this.geologicalResource;
   }
};


void GeologicalGeographicMapCellPosition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


