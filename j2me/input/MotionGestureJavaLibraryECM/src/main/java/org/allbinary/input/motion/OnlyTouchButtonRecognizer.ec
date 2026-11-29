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
import "TouchButtonRecognizer"

public class OnlyTouchButtonRecognizer : MotionRecognizer
{
public:
   TouchButtonRecognizer touchButtonRecognizer;
   bool touchButtonProcessing;

   void jfields_OnlyTouchButtonRecognizer()
   {
    this.touchButtonProcessing = false;
   }
   OnlyTouchButtonRecognizer jinit_OnlyTouchButtonRecognizer_0()
   {
      jinit_MotionRecognizer_0();
      jfields_OnlyTouchButtonRecognizer();
      {
        this.touchButtonRecognizer = (TouchButtonRecognizer { }).jinit_TouchButtonRecognizer_0();
      }
      return this;
   }
   virtual void processStartMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        if (this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId)) {
            this.touchButtonProcessing = true;
        }
   }
   virtual void processEndMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        if (this.touchButtonProcessing) {
            this.touchButtonProcessing = false;
        }
        if (this.touchButtonRecognizer.releaseTouchButtonInput(x, y, deviceId)) {
            return;
        }
   }
   virtual void processDraggedMotionEvent(int x, int y, int deviceId, int modifiers)
   {
        if (this.touchButtonProcessing) {
            this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId);
        }
   }
};


void OnlyTouchButtonRecognizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


