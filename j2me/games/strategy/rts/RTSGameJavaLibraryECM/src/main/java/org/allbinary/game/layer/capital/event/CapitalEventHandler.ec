/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "CapitalEventListenerInterface"
import "CapitalEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class CapitalEventHandler : BasicEventHandler
{
public:
   CapitalEventHandler jinit_CapitalEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject capitalEventListenerInterface;
        capitalEventListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(capitalEventListenerInterface, "onCapitalChangeEvent"))(capitalEventListenerInterface, ((CapitalEvent)(eventObject)));
   }
};


void CapitalEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


