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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GPoint"

public class CustomGPoint : GPoint
{
public:
   int cx;
   int cy;
   int cz;
   CustomGPoint jinit_CustomGPoint_3(int x, int y, int z)
   {
      {
        jinit_GPoint_3(x, y, z);
      }
      return this;
   }
   virtual void setX(int x)
   {
        this.cx = x;
   }
   virtual int getX()
   {
        return this.cx;
   }
   virtual void setY(int y)
   {
        this.cy = y;
   }
   virtual int getY()
   {
        return this.cy;
   }
   virtual void setZ(int z)
   {
        this.cz = z;
   }
   virtual int getZ()
   {
        return this.cz;
   }
};

CustomGPoint CustomGPoint_NULL_CUSTOM_POINT;

void CustomGPoint_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CustomGPoint_NULL_CUSTOM_POINT = (CustomGPoint { }).jinit_CustomGPoint_3(0, 0, 0);
}

CustomGPoint CustomGPoint_getInstance1(GPoint point)
{
        return (CustomGPoint { }).jinit_CustomGPoint_3(point.getX(), point.getY(), point.getZ());
}

CustomGPoint CustomGPoint_getInstance3(int x, int y)
{
        return (CustomGPoint { }).jinit_CustomGPoint_3(x, y, 3);
}


