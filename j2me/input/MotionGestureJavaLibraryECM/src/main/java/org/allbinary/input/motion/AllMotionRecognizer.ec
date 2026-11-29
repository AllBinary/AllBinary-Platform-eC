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
import "LogUtil"
import "MotionGestureRecognizer"
import "TouchButtonRecognizer"
import "GPointCircularPool"
import "CustomGPoint"

public class AllMotionRecognizer : MotionRecognizer
{
public:
   LogUtil logUtil;
   MotionGestureRecognizer motionGestureRecognizer;
   bool touchButtonProcessing;
   TouchButtonRecognizer touchButtonRecognizer;
   int id;
   int lastX;
   int lastY;

   void jfields_AllMotionRecognizer()
   {
    this.logUtil = LogUtil_getInstance();
    this.touchButtonProcessing = false;
   }
   AllMotionRecognizer jinit_AllMotionRecognizer_0()
   {
      int jtemp1;
      jinit_MotionRecognizer_0();
      jfields_AllMotionRecognizer();
      {
        jtemp1 = AllMotionRecognizer_index; AllMotionRecognizer_index++;
        this.id = jtemp1;
        this.motionGestureRecognizer = (MotionGestureRecognizer { }).jinit_MotionGestureRecognizer_1(this.id);
        this.touchButtonRecognizer = (TouchButtonRecognizer { }).jinit_TouchButtonRecognizer_0();
      }
      return this;
   }
   virtual void processStartMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        if (this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId)) {
            this.touchButtonProcessing = true;
        }
        if (!this.touchButtonProcessing) {
            CustomGPoint point;
            point = ((CustomGPoint)((AllMotionRecognizer_jclinit(), AllMotionRecognizer_pointCircularPool).getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processPressedMotionEvent(point, deviceId, modifiers);
        }
   }
   virtual void processEndMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        if (this.touchButtonRecognizer.releaseTouchButtonInput(x, y, deviceId)) {
        }
        if (!this.touchButtonProcessing) {
            CustomGPoint point;
            point = ((CustomGPoint)((AllMotionRecognizer_jclinit(), AllMotionRecognizer_pointCircularPool).getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processReleasedMotionEvent(point, deviceId, modifiers);
        }
        if (this.touchButtonProcessing) {
            this.touchButtonProcessing = false;
        }
   }
   virtual void processDraggedMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        if (this.touchButtonProcessing) {
            this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId);
        }
        if (!this.touchButtonProcessing) {
            CustomGPoint point;
            point = ((CustomGPoint)((AllMotionRecognizer_jclinit(), AllMotionRecognizer_pointCircularPool).getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processDraggedMotionEvent(point, deviceId, modifiers);
        }
   }
   virtual void processMovedMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        if (x != this.lastX || y != this.lastY) {
            CustomGPoint point;
            this.lastX = x;
            this.lastY = y;
            point = ((CustomGPoint)((AllMotionRecognizer_jclinit(), AllMotionRecognizer_pointCircularPool).getNextInstance()));
            point.setX(x);
            point.setY(y);
            this.motionGestureRecognizer.processMovedMotionEvent(point, deviceId, modifiers);
        }
   }
   virtual void processScrolledMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        CustomGPoint point;
        point = ((CustomGPoint)((AllMotionRecognizer_jclinit(), AllMotionRecognizer_pointCircularPool).getNextInstance()));
        point.setX(x);
        point.setY(y);
        this.motionGestureRecognizer.processScrolledMotionEvent(point, deviceId, modifiers);
   }
   virtual MotionGestureRecognizer getMotionGestureRecognizer()
   {
        return this.motionGestureRecognizer;
   }
};

int AllMotionRecognizer_index = 0;
GPointCircularPool AllMotionRecognizer_pointCircularPool;

void AllMotionRecognizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllMotionRecognizer_pointCircularPool = (GPointCircularPool { }).jinit_GPointCircularPool_1(40);
}


