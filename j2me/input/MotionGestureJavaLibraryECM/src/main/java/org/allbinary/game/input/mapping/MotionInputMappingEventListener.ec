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
// package org.allbinary.game.input.mapping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputMappingEventListenerInterface"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "GameKeyCompleteMotionGestureInputEventFactory"
import "BasicTouchInputFactory"
import "InputMappingEvent"

public class MotionInputMappingEventListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InputMappingEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   MotionInputMappingEventListener jinit_MotionInputMappingEventListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual void onInputMappingEvent(InputMappingEvent inputMappingEvent)
   {
      GameKeyCompleteMotionGestureInputEventFactory jtemp2;
      BasicTouchInputFactory jtemp3;
        jtemp2 = GameKeyCompleteMotionGestureInputEventFactory_getInstance();
        jtemp2.updateAll();
        jtemp3 = BasicTouchInputFactory_getInstance();
        jtemp3.updateAll(inputMappingEvent.getInputToGameKeyMapping());
   }
};


void MotionInputMappingEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


