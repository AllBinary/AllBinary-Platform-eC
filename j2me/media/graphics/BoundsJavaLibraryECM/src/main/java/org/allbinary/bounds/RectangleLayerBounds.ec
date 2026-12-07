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
// package org.allbinary.bounds
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerBounds"
import "Rectangle"
import "BoundsVisitorInterface"

public class RectangleLayerBounds : LayerBounds
{
public:
   RectangleLayerBounds jinit_RectangleLayerBounds_1(Rectangle rectangle)
   {
      {
        jinit_LayerBounds_1(rectangle);
      }
      return this;
   }
   virtual void visit(JObject boundsVisitorInterface)
   {
      GPoint jtemp1;
      GPoint jtemp2;
        if (((int (*)(void *))JR_method(boundsVisitorInterface, "getX"))(boundsVisitorInterface) > this.rectangle.getMaxX()) {
            ((void (*)(void *))JR_method(boundsVisitorInterface, "maxX"))(boundsVisitorInterface);
        }
        if (((int (*)(void *))JR_method(boundsVisitorInterface, "getY"))(boundsVisitorInterface) > this.rectangle.getMaxY()) {
            ((void (*)(void *))JR_method(boundsVisitorInterface, "maxY"))(boundsVisitorInterface);
        }
        jtemp1 = this.rectangle.getPoint();
        if (((int (*)(void *))JR_method(boundsVisitorInterface, "getX"))(boundsVisitorInterface) < jtemp1.getX()) {
            ((void (*)(void *))JR_method(boundsVisitorInterface, "minX"))(boundsVisitorInterface);
        }
        jtemp2 = this.rectangle.getPoint();
        if (((int (*)(void *))JR_method(boundsVisitorInterface, "getY"))(boundsVisitorInterface) < jtemp2.getY()) {
            ((void (*)(void *))JR_method(boundsVisitorInterface, "minY"))(boundsVisitorInterface);
        }
   }
};


void RectangleLayerBounds_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


