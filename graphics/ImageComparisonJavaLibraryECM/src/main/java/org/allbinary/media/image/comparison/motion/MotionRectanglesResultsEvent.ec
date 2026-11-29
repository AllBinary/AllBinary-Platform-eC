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
import "AllBinaryEventObject"
import "MotionRectangles"

public class MotionRectanglesResultsEvent : AllBinaryEventObject
{
public:
   Long frame;
   MotionRectangles motionRectangles;
   MotionRectanglesResultsEvent jinit_MotionRectanglesResultsEvent_3(JObject anyType, Long frame, MotionRectangles motionRectangles)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        this.frame = frame;
        this.setMotionRectangles(motionRectangles);
      }
      return this;
   }
   virtual MotionRectangles getMotionRectangles()
   {
        return this.motionRectangles;
   }
   virtual void setMotionRectangles(MotionRectangles motionRectangles)
   {
        this.motionRectangles = motionRectangles;
   }
   virtual Long getFrame()
   {
        return this.frame;
   }
};


void MotionRectanglesResultsEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


