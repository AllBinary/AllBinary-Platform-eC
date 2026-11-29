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
// package org.allbinary.bounds.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "BoundsChangeEventListener"
import "BoundsChangeEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class BoundsChangeEventHandler : BasicEventHandler
{
public:
   BoundsChangeEventHandler jinit_BoundsChangeEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject boundsChangeEventListener;
        boundsChangeEventListener = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(boundsChangeEventListener, "onBoundsChangeEvent"))(boundsChangeEventListener, ((BoundsChangeEvent)(eventObject)));
   }
};

BasicEventHandler BoundsChangeEventHandler_SINGLETON;

void BoundsChangeEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BoundsChangeEventHandler_SINGLETON = (BoundsChangeEventHandler { }).jinit_BoundsChangeEventHandler_0();
}

BasicEventHandler BoundsChangeEventHandler_getInstance()
{
        return (BoundsChangeEventHandler_jclinit(), BoundsChangeEventHandler_SINGLETON);
}


