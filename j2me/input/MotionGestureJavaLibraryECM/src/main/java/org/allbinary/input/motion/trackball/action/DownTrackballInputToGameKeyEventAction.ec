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
// package org.allbinary.input.motion.trackball.action
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameKeyCompleteMotionGestureInputEvent"
import "NullUtil"
import "TrackballMotionGestureFactory"
import "PlatformInputMappingFactory"

public class DownTrackballInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
{
public:
   DownTrackballInputToGameKeyEventAction jinit_DownTrackballInputToGameKeyEventAction_0()
   {
      TrackballMotionGestureFactory jtemp3;
      PersistentInputMapping jtemp4;
      PlatformInputMappingFactory jtemp5;
      {
        jtemp5 = PlatformInputMappingFactory_getInstance();
        jtemp3 = TrackballMotionGestureFactory_getInstance();
        jtemp4 = jtemp5.getPersistentInputMappingInstance();
        jinit_GameKeyCompleteMotionGestureInputEvent_3(JR_lit("Down Action"), jtemp3.DOWN, jtemp4.getInputMapping());
      }
      return this;
   }
};

JObject DownTrackballInputToGameKeyEventAction_instance;

void DownTrackballInputToGameKeyEventAction_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   DownTrackballInputToGameKeyEventAction_instance = jtemp1.NULL_OBJECT;
}

GameKeyCompleteMotionGestureInputEvent DownTrackballInputToGameKeyEventAction_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((DownTrackballInputToGameKeyEventAction_jclinit(), DownTrackballInputToGameKeyEventAction_instance) == jtemp2.NULL_OBJECT) {
            DownTrackballInputToGameKeyEventAction_instance = (DownTrackballInputToGameKeyEventAction { }).jinit_DownTrackballInputToGameKeyEventAction_0();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)((DownTrackballInputToGameKeyEventAction_jclinit(), DownTrackballInputToGameKeyEventAction_instance)));
}


