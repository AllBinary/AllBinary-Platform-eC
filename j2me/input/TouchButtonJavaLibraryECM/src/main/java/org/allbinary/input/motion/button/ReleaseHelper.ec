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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TouchButtonRecognizer"
import "TouchButtonInput"
import "GameKeyEvent"

public class ReleaseHelper : JObject
{
public:
   TouchButtonRecognizer touchButtonRecognizer;
   ReleaseHelper jinit_ReleaseHelper_1(TouchButtonRecognizer touchButtonRecognizer)
   {
      jinit_JObject_0();
      {
        this.touchButtonRecognizer = touchButtonRecognizer;
      }
      return this;
   }
   virtual void release(TouchButtonInput touchButtonInput, int deviceId)
   {
      UpGameKeyEventHandlerBase jtemp1;
        TouchButtonInput nextTouchButtonInput;
        GameKeyEvent gameKeyEvent;
        nextTouchButtonInput = null;
        gameKeyEvent = null;
        { int index; for (index = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size() - 1; index >= 0; index--) {
            nextTouchButtonInput = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get_(index);
            gameKeyEvent = nextTouchButtonInput.getGameKeyEvent();
            this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent(gameKeyEvent);
            jtemp1 = this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice(deviceId);
            jtemp1.fireEvent(gameKeyEvent);
            this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt(index);
        } }
   }
};


void ReleaseHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


