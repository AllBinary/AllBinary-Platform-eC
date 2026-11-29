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
// package org.allbinary.layer.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "ScrollMapEventListenerInterface"
import "ScrollMapEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class ScrollMapEventHandler : BasicEventHandler
{
public:
   ScrollMapEventHandler jinit_ScrollMapEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject scrollMapEventListenerInterface;
        scrollMapEventListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(scrollMapEventListenerInterface, "onMoveEvent"))(scrollMapEventListenerInterface, ((ScrollMapEvent)(eventObject)));
   }
};

ScrollMapEventHandler ScrollMapEventHandler_SINGLETON;

void ScrollMapEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScrollMapEventHandler_SINGLETON = (ScrollMapEventHandler { }).jinit_ScrollMapEventHandler_0();
}

ScrollMapEventHandler ScrollMapEventHandler_getInstance()
{
        return (ScrollMapEventHandler_jclinit(), ScrollMapEventHandler_SINGLETON);
}


