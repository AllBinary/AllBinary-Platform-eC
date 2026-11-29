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
// package org.allbinary.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RectangleCollisionUtil"
import "GPoint"
import "BasicArrayList"

public class RectangleCollisionPointUtil : JObject
{
public:
   RectangleCollisionPointUtil jinit_RectangleCollisionPointUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void RectangleCollisionPointUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

bool RectangleCollisionPointUtil_allPointsInside(int rectX1, int rectY1, int rectX2, int rectY2, BasicArrayList list)
{
      int jtemp1;
        RectangleCollisionUtil rectangleCollisionUtil;
        GPoint point;
        rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
        point = null;
        index--; jtemp1 = index;
        { int index; for (index = list.size(); jtemp1 >= 0; ) {
            point = ((GPoint)(list.objectArray[index]));
            if (!rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, point.getX(), point.getY())) {
                return false;
            }
        } }
        return true;
}

bool RectangleCollisionPointUtil_allPointsInsideCell(int rectX1, int rectY1, int rectX2, int rectY2, BasicArrayList list, int xCellSize, int yCellSize)
{
      int jtemp2;
        RectangleCollisionUtil rectangleCollisionUtil;
        GPoint point;
        rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
        point = null;
        index--; jtemp2 = index;
        { int index; for (index = list.size(); jtemp2 >= 0; ) {
            point = ((GPoint)(list.objectArray[index]));
            if (!rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, point.getX() * xCellSize, point.getY() * yCellSize)) {
                return false;
            }
        } }
        return true;
}


