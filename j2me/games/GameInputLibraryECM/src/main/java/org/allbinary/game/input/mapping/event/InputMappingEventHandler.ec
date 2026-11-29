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
// package org.allbinary.game.input.mapping.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "InputMappingEventListenerInterface"
import "InputMappingEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class InputMappingEventHandler : BasicEventHandler
{
public:
   InputMappingEventHandler jinit_InputMappingEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject inputMappingEventListenerInterface;
        inputMappingEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(inputMappingEventListenerInterface, "onInputMappingEvent"))(inputMappingEventListenerInterface, ((InputMappingEvent)(eventObject)));
   }
};

InputMappingEventHandler InputMappingEventHandler_gameKeyEventHandler;

void InputMappingEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputMappingEventHandler_gameKeyEventHandler = (InputMappingEventHandler { }).jinit_InputMappingEventHandler_0();
}

InputMappingEventHandler InputMappingEventHandler_getInstance()
{
        return (InputMappingEventHandler_jclinit(), InputMappingEventHandler_gameKeyEventHandler);
}


