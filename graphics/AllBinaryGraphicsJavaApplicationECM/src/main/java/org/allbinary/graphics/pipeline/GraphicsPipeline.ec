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
// package org.allbinary.graphics.pipeline
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicGraphicsPipeline"
import "BasicArrayList"
import "BasicArrayListD"
import "GPoint"
import "PointFactory"

public class GraphicsPipeline : BasicGraphicsPipeline
{
public:
   GraphicsPipeline jinit_GraphicsPipeline_1(BasicArrayList points)
   {
      {
        jinit_BasicGraphicsPipeline_1(points);
      }
      return this;
   }
   virtual void rotateTheta(double aTheta)
   {
      PointFactory jtemp1;
        BasicArrayList newVector;
        int size;
        newVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = this.pointBasicArrayList.size();
        { int index; for (index = 0; index < size; index++) {
            GPoint secondPoint;
            double secondX;
            double secondY;
            GPoint point;
            secondPoint = ((GPoint)(this.pointBasicArrayList.get_(index)));
            secondX = (((double) secondPoint.getX()) * cos(aTheta)) - (((double) secondPoint.getY()) * sin(aTheta));
            secondY = (((double) secondPoint.getX()) * sin(aTheta)) + (((double) secondPoint.getY()) * cos(aTheta));
            jtemp1 = PointFactory_getInstance();
            point = jtemp1.createXY((((int) secondX)), (((int) secondY)));
            newVector.add(point);
        } }
        this.pointBasicArrayList = newVector;
   }
};


void GraphicsPipeline_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


