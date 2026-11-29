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
// package org.allbinary.input.motion.gesture.observer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionGestureConfigurationFactory"
import "MotionGestureConfiguration"
import "ResolveCompleteMotionGestureListener"
import "NullCompleteMotionGestureReceiver"
import "CompleteMotionGestureListenerInterface"

public class MotionGestureReceiveInterfaceFactory : JObject
{
public:

   MotionGestureReceiveInterfaceFactory jinit_MotionGestureReceiveInterfaceFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void MotionGestureReceiveInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject MotionGestureReceiveInterfaceFactory_getInstance()
{
        MotionGestureConfiguration configuration;
        configuration = MotionGestureConfigurationFactory_getInstance();
        if (!configuration.isExecutingActionsAllowed()) {
            return (NullCompleteMotionGestureReceiver { }).jinit_NullCompleteMotionGestureReceiver_0();
        } else {
            return (ResolveCompleteMotionGestureListener { }).jinit_ResolveCompleteMotionGestureListener_0();
        }
}


