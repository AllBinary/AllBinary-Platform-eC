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
// package org.allbinary.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionRecognizer"
import "MotionGestureRecognizer"
import "GPointCircularPool"
import "CustomGPoint"

public class GestureOnlyMotionRecognizer : MotionRecognizer
{
public:
   MotionGestureRecognizer motionGestureRecognizer;
   int id;
   GestureOnlyMotionRecognizer jinit_GestureOnlyMotionRecognizer_0()
   {
      int jtemp1;
      jinit_MotionRecognizer_0();
      {
        jtemp1 = GestureOnlyMotionRecognizer_index; GestureOnlyMotionRecognizer_index++;
        this.id = jtemp1;
        this.motionGestureRecognizer = (MotionGestureRecognizer { }).jinit_MotionGestureRecognizer_1(this.id);
      }
      return this;
   }
   virtual void processStartMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        CustomGPoint point;
        point = ((CustomGPoint)((GestureOnlyMotionRecognizer_jclinit(), GestureOnlyMotionRecognizer_pointCircularPool).getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processPressedMotionEvent(point, deviceId, modifiers);
   }
   virtual void processEndMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        CustomGPoint point;
        point = ((CustomGPoint)((GestureOnlyMotionRecognizer_jclinit(), GestureOnlyMotionRecognizer_pointCircularPool).getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processReleasedMotionEvent(point, deviceId, modifiers);
   }
   virtual void processDraggedMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        CustomGPoint point;
        point = ((CustomGPoint)((GestureOnlyMotionRecognizer_jclinit(), GestureOnlyMotionRecognizer_pointCircularPool).getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processDraggedMotionEvent(point, deviceId, modifiers);
   }
};

int GestureOnlyMotionRecognizer_index = 0;
GPointCircularPool GestureOnlyMotionRecognizer_pointCircularPool;

void GestureOnlyMotionRecognizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GestureOnlyMotionRecognizer_pointCircularPool = (GPointCircularPool { }).jinit_GPointCircularPool_1(40);
}


