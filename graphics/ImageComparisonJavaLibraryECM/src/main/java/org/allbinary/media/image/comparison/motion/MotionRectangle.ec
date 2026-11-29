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
// package org.allbinary.media.image.comparison.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Rectangle"
import "BasicArrayList"
import "BasicArrayListD"

public class MotionRectangle : JObject
{
public:
   Rectangle rectangle;
   BasicArrayList pixelDeltaVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Cloneable") || JObject::jimplements(jname);
   }
   MotionRectangle jinit_MotionRectangle_1(Rectangle rectangle)
   {
      jinit_JObject_0();
      {
        this.setRectangle(rectangle);
        this.setPixelDeltaVector((BasicArrayListD { }).jinit_BasicArrayListD_0());
      }
      return this;
   }
   virtual Rectangle getRectangle()
   {
        return this.rectangle;
   }
   virtual void setRectangle(Rectangle rectangle)
   {
        this.rectangle = rectangle;
   }
   virtual BasicArrayList getPixelDeltaVector()
   {
        return this.pixelDeltaVector;
   }
   virtual void setPixelDeltaVector(BasicArrayList pixelDeltaVector)
   {
        this.pixelDeltaVector = pixelDeltaVector;
   }
   virtual JObject clone()
   {
      Rectangle jtemp1;
      BasicArrayList jtemp2;
        MotionRectangle motionRectangle;
        jtemp1 = this.getRectangle();
        motionRectangle = (MotionRectangle { }).jinit_MotionRectangle_1(((Rectangle)(jtemp1.clone())));
        jtemp2 = this.getPixelDeltaVector();
        motionRectangle.setPixelDeltaVector(((BasicArrayList)(jtemp2.clone())));
        return motionRectangle;
   }
};


void MotionRectangle_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


