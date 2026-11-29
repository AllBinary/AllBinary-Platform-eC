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
import "StringMaker"
import "PositionStrings"
import "CommonSeps"

public class GPoint : JObject
{
public:
   int x;
   int y;
   int z;
   GPoint jinit_GPoint_3(int x, int y, int z)
   {
      jinit_JObject_0();
      {
        this.x = x;
        this.y = y;
        this.z = z;
      }
      return this;
   }
   virtual int getX()
   {
        return this.x;
   }
   virtual int getY()
   {
        return this.y;
   }
   virtual int getZ()
   {
        return this.z;
   }
   virtual int getRawX()
   {
        return this.x;
   }
   virtual int getRawY()
   {
        return this.y;
   }
   virtual int getRawZ()
   {
        return this.z;
   }
   virtual JString toString()
   {
        return GPoint_toStringStatic(this.getX(), this.getY(), this.getZ());
   }
};

JString GPoint_POINT_LABEL;

void GPoint_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GPoint_POINT_LABEL = JR_lit("Point: ");
}

GPoint GPoint_getInstance1(GPoint point)
{
        return (GPoint { }).jinit_GPoint_3(point.getX(), point.getY(), point.getZ());
}

JString GPoint_toStringStatic(int x, int y, int z)
{
      CommonSeps jtemp1;
      CommonSeps jtemp2;
        StringMaker stringBuffer;
        PositionStrings positionStrings;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        positionStrings = PositionStrings_getInstance();
        stringBuffer.append((GPoint_jclinit(), GPoint_POINT_LABEL));
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.appendint(x);
        jtemp1 = CommonSeps_getInstance();
        stringBuffer.append(jtemp1.SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.appendint(y);
        jtemp2 = CommonSeps_getInstance();
        stringBuffer.append(jtemp2.SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.appendint(z);
        return stringBuffer.toString();
}


