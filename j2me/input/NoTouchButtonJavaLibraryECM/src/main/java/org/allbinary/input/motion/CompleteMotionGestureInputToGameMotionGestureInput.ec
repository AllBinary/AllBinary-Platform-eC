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
import "CommonStrings"
import "PreLogUtil"

public class CompleteMotionGestureInputToGameMotionGestureInput : JObject
{
public:
   CommonStrings commonStrings;

   void jfields_CompleteMotionGestureInputToGameMotionGestureInput()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   CompleteMotionGestureInputToGameMotionGestureInput jinit_CompleteMotionGestureInputToGameMotionGestureInput_0()
   {
      jinit_JObject_0();
      jfields_CompleteMotionGestureInputToGameMotionGestureInput();
      return this;
   }
   virtual void init()
   {
        PreLogUtil_put(JR_lit("No Touch Button = No Compound Motion Gestures"), this, this.commonStrings.INIT);
   }
};

CompleteMotionGestureInputToGameMotionGestureInput CompleteMotionGestureInputToGameMotionGestureInput_instance;

void CompleteMotionGestureInputToGameMotionGestureInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CompleteMotionGestureInputToGameMotionGestureInput_instance = (CompleteMotionGestureInputToGameMotionGestureInput { }).jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
}

CompleteMotionGestureInputToGameMotionGestureInput CompleteMotionGestureInputToGameMotionGestureInput_getInstance()
{
        return (CompleteMotionGestureInputToGameMotionGestureInput_jclinit(), CompleteMotionGestureInputToGameMotionGestureInput_instance);
}


