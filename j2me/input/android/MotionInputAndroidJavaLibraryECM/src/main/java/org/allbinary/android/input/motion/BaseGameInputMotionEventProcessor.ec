/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionEventProcessor"
import "CommonStrings"
import "GameMotionGestureListener"
import "MotionGestureReceiveInterfaceFactory"
import "MotionEvent"
import "BasicMotionGesturesHandler"

public class BaseGameInputMotionEventProcessor : MotionEventProcessor
{
public:
   CommonStrings commonStrings;
   GameMotionGestureListener gameMotionGestureListener;

   void jfields_BaseGameInputMotionEventProcessor()
   {
    this.commonStrings = CommonStrings_getInstance();
   }
   BaseGameInputMotionEventProcessor jinit_BaseGameInputMotionEventProcessor_0()
   {
      jinit_MotionEventProcessor_0();
      jfields_BaseGameInputMotionEventProcessor();
      {
        this.gameMotionGestureListener = (GameMotionGestureListener { }).jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory_getInstance());
        this.addListener();
      }
      return this;
   }
   virtual void process(MotionEvent motionEvent)
   {
   }
   virtual void addListener()
   {
        BasicMotionGesturesHandler motionGesturesHandler;
        motionGesturesHandler = BasicMotionGesturesHandler_getInstance();
        motionGesturesHandler.addListenerInterface(this.gameMotionGestureListener);
   }
};


void BaseGameInputMotionEventProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


