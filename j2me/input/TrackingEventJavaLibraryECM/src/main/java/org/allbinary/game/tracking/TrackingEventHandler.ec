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
// package org.allbinary.game.tracking
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "TrackingEventListenerInterface"
import "TrackingEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class TrackingEventHandler : BasicEventHandler
{
public:
   TrackingEventHandler jinit_TrackingEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject trackingEventListenerInterface;
        trackingEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(trackingEventListenerInterface, "onMovement"))(trackingEventListenerInterface, ((TrackingEvent)(eventObject)));
   }
};

TrackingEventHandler TrackingEventHandler_instance;

void TrackingEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TrackingEventHandler_instance = (TrackingEventHandler { }).jinit_TrackingEventHandler_0();
}

TrackingEventHandler TrackingEventHandler_getInstance()
{
        return (TrackingEventHandler_jclinit(), TrackingEventHandler_instance);
}


