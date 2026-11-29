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
import "CellPosition"
import "GPoint"
import "PointFactory"

public class GeographicMapCellPosition : CellPosition
{
public:
   GPoint point;
   GPoint midPoint;
   GeographicMapCellPosition jinit_GeographicMapCellPosition_6(int column, int row, int columns, int rows, int width, int height)
   {
      {
        int x;
        int y;
        PointFactory pointFactory;
        jinit_CellPosition_4(column, row, columns, rows);
        x = this.getColumn() * width;
        y = this.getRow() * height;
        pointFactory = PointFactory_getInstance();
        this.point = pointFactory.createXY(x, y);
        this.midPoint = pointFactory.createXY(x + (width >> 1), y + (height >> 1));
      }
      return this;
   }
   virtual GPoint getPoint()
   {
        return this.point;
   }
   virtual GPoint getMidPoint()
   {
        return this.midPoint;
   }
   virtual void setMidPoint(GPoint midPoint)
   {
        this.midPoint = midPoint;
   }
};


void GeographicMapCellPosition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


