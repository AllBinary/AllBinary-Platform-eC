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

public class RectangleCollisionUtil : JObject
{
public:
   RectangleCollisionUtil jinit_RectangleCollisionUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual bool isCollision(int rectX1, int rectY1, int rectX2, int rectY2, int rect2X1, int rect2Y1, int rect2X2, int rect2Y2)
   {
        if (rect2X1 >= rectX2 || rect2Y1 >= rectY2 || rect2X2 <= rectX1 || rect2Y2 <= rectY1) {
            return false;
        } else {
            return true;
        }
   }
   virtual bool isInside(int rectX1, int rectY1, int rectX2, int rectY2, int x, int y)
   {
        if (x >= rectX2 || y >= rectY2 || x <= rectX1 || y <= rectY1) {
            return false;
        } else {
            return true;
        }
   }
};

RectangleCollisionUtil RectangleCollisionUtil_instance;

void RectangleCollisionUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RectangleCollisionUtil_instance = (RectangleCollisionUtil { }).jinit_RectangleCollisionUtil_0();
}

RectangleCollisionUtil RectangleCollisionUtil_getInstance()
{
        return (RectangleCollisionUtil_jclinit(), RectangleCollisionUtil_instance);
}


