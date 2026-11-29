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
// package org.allbinary.logic.util.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class EventStrings : JObject
{
public:
   JString PERFORMANCE_MESSAGE;
   JString TOTAL_LISTENERS;
   JString LISTENER_LABEL;
   JString FIRE_EVENT;

   void jfields_EventStrings()
   {
    this.PERFORMANCE_MESSAGE = JR_lit("Use Custom onEvent Methods for needed optimization");
    this.TOTAL_LISTENERS = JR_lit("Total Listeners: ");
    this.LISTENER_LABEL = JR_lit(" Listener: ");
    this.FIRE_EVENT = JR_lit("fireEvent");
   }

   EventStrings jinit_EventStrings_0()
   {
      jinit_JObject_0();
      jfields_EventStrings();
      return this;
   }
};

EventStrings EventStrings_instance;

void EventStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EventStrings_instance = (EventStrings { }).jinit_EventStrings_0();
}

EventStrings EventStrings_getInstance()
{
        return (EventStrings_jclinit(), EventStrings_instance);
}


