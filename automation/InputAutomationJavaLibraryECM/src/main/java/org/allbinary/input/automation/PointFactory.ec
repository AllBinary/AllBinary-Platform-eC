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
import "Point"

public class PointFactory : JObject
{
public:
   PointFactory jinit_PointFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

Point * * PointFactory_pointArray;

void PointFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PointFactory_pointArray = ((Point * *) JR_newArray2(sizeof(Point), 2, 3000, 3000));
}

Point PointFactory_getInstance2(int x, int y)
{
        Point point;
        point = (PointFactory_jclinit(), PointFactory_pointArray)[x][y];
        if (point == null) {
            (PointFactory_jclinit(), PointFactory_pointArray)[x][y] = (Point { }).jinit_Point_2(x, y);
            point = (PointFactory_jclinit(), PointFactory_pointArray)[x][y];
        }
        return point;
}


