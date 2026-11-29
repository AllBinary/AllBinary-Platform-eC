/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

public class LastDisplayChangeEventHandler : BasicEventHandler
{
public:
   LastDisplayChangeEventHandler jinit_LastDisplayChangeEventHandler_0()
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

LastDisplayChangeEventHandler LastDisplayChangeEventHandler_SINGLETON;

void LastDisplayChangeEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LastDisplayChangeEventHandler_SINGLETON = (LastDisplayChangeEventHandler { }).jinit_LastDisplayChangeEventHandler_0();
}

LastDisplayChangeEventHandler LastDisplayChangeEventHandler_getInstance()
{
        return (LastDisplayChangeEventHandler_jclinit(), LastDisplayChangeEventHandler_SINGLETON);
}


