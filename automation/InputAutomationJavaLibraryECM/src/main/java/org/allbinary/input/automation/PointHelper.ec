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
// package org.allbinary.input.automation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PointFactory"
import "Point"
import "Rectangle"

public class PointHelper : JObject
{
public:
   PointHelper jinit_PointHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

double PointHelper_two = 2.0;

void PointHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Point PointHelper_getCenterPoint(Rectangle rectangle)
{
        double x;
        double y;
        x = ((double) rectangle.getX()) + ((double) rectangle.getWidth()) / PointHelper_two;
        y = ((double) rectangle.getY()) + ((double) rectangle.getHeight()) / PointHelper_two;
        return PointFactory_getInstance2(((int) x), ((int) y));
}


