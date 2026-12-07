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
import "ReleaseHelper"
import "TouchButtonRecognizer"
import "CancelTouchButtonInputFactory"
import "TouchButtonInput"
import "GameKeyEvent"

public class MultitouchReleaseHelper : ReleaseHelper
{
public:
   MultitouchReleaseHelper jinit_MultitouchReleaseHelper_1(TouchButtonRecognizer touchButtonRecognizer)
   {
      {
        jinit_ReleaseHelper_1(touchButtonRecognizer);
      }
      return this;
   }
   virtual void release(TouchButtonInput touchButtonInput, int deviceId)
   {
      CancelTouchButtonInputFactory jtemp1;
      UpGameKeyEventHandlerBase jtemp2;
        TouchButtonInput cancelTouchButtonInput;
        TouchButtonInput nextTouchButtonInput;
        GameKeyEvent gameKeyEvent;
        jtemp1 = CancelTouchButtonInputFactory_getInstance();
        cancelTouchButtonInput = jtemp1.getCancel(touchButtonInput);
        nextTouchButtonInput = null;
        gameKeyEvent = null;
        { int index; for (index = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size() - 1; index >= 0; index--) {
            nextTouchButtonInput = this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get_(index);
            if (cancelTouchButtonInput == nextTouchButtonInput) {
                gameKeyEvent = nextTouchButtonInput.getGameKeyEvent();
                this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                jtemp2 = this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice(deviceId);
                jtemp2.fireEvent(gameKeyEvent);
                this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt(index);
            }
        } }
   }
};


void MultitouchReleaseHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


