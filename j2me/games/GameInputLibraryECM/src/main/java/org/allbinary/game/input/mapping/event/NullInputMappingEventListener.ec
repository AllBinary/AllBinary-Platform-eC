/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.input.mapping.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputMappingEventListenerInterface"
import "InputMappingEvent"
import "AllBinaryEventObject"

public class NullInputMappingEventListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InputMappingEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   NullInputMappingEventListener jinit_NullInputMappingEventListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onInputMappingEvent(InputMappingEvent inputMappingEvent)
   {
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
   }
};

NullInputMappingEventListener NullInputMappingEventListener_NULL_INPUT_MAPPING_EVENT_LISTENER;

void NullInputMappingEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullInputMappingEventListener_NULL_INPUT_MAPPING_EVENT_LISTENER = (NullInputMappingEventListener { }).jinit_NullInputMappingEventListener_0();
}


