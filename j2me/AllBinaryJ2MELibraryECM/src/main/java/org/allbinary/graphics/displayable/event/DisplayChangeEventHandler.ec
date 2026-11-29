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
// package org.allbinary.graphics.displayable.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "DisplayChangeEventListener"
import "DisplayChangeEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class DisplayChangeEventHandler : BasicEventHandler
{
public:
   DisplayChangeEventHandler jinit_DisplayChangeEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject displayChangeEventListener;
        displayChangeEventListener = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(displayChangeEventListener, "onDisplayChangeEvent"))(displayChangeEventListener, ((DisplayChangeEvent)(eventObject)));
   }
};

DisplayChangeEventHandler DisplayChangeEventHandler_SINGLETON;

void DisplayChangeEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DisplayChangeEventHandler_SINGLETON = (DisplayChangeEventHandler { }).jinit_DisplayChangeEventHandler_0();
}

DisplayChangeEventHandler DisplayChangeEventHandler_getInstance()
{
        return (DisplayChangeEventHandler_jclinit(), DisplayChangeEventHandler_SINGLETON);
}


