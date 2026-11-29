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
// package org.allbinary.game.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "DemoGameMidletEventListener"
import "DemoGameMidletEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class DemoGameMidletEventHandler : BasicEventHandler
{
public:
   DemoGameMidletEventHandler jinit_DemoGameMidletEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject demoGameMidletEventListener;
        demoGameMidletEventListener = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(demoGameMidletEventListener, "onDemoGameMidletEvent"))(demoGameMidletEventListener, ((DemoGameMidletEvent)(eventObject)));
   }
};

DemoGameMidletEventHandler DemoGameMidletEventHandler_gameKeyEventHandler;

void DemoGameMidletEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DemoGameMidletEventHandler_gameKeyEventHandler = (DemoGameMidletEventHandler { }).jinit_DemoGameMidletEventHandler_0();
}

DemoGameMidletEventHandler DemoGameMidletEventHandler_getInstance()
{
        return (DemoGameMidletEventHandler_jclinit(), DemoGameMidletEventHandler_gameKeyEventHandler);
}


