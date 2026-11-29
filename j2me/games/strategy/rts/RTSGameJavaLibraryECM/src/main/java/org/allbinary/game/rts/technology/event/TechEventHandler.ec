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
// package org.allbinary.game.rts.technology.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "TechEventListenerInterface"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class TechEventHandler : BasicEventHandler
{
public:
   TechEventHandler jinit_TechEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject techEventListenerInterface;
        techEventListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(techEventListenerInterface, "onTechEvent"))(techEventListenerInterface, eventObject);
   }
};

TechEventHandler TechEventHandler_eventHandler;

void TechEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TechEventHandler_eventHandler = (TechEventHandler { }).jinit_TechEventHandler_0();
}

TechEventHandler TechEventHandler_getInstance()
{
        return (TechEventHandler_jclinit(), TechEventHandler_eventHandler);
}


