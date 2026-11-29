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
// package org.allbinary.input.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "VirtualKeyboardEvent"
import "BooleanFactory"
import "VirtualKeyboardEventListenerInterface"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class VirtualKeyboardEventHandler : BasicEventHandler
{
public:
   VirtualKeyboardEvent SHOW_EVENT;
   VirtualKeyboardEvent HIDE_EVENT;

   void jfields_VirtualKeyboardEventHandler()
   {
      BooleanFactory jtemp1;
      BooleanFactory jtemp2;
    jtemp1 = BooleanFactory_getInstance();
    this.SHOW_EVENT = (VirtualKeyboardEvent { }).jinit_VirtualKeyboardEvent_1(jtemp1.TRUE);
    jtemp2 = BooleanFactory_getInstance();
    this.HIDE_EVENT = (VirtualKeyboardEvent { }).jinit_VirtualKeyboardEvent_1(jtemp2.FALSE);
   }
   VirtualKeyboardEventHandler jinit_VirtualKeyboardEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      jfields_VirtualKeyboardEventHandler();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject virtualKeyboardEventListenerInterface;
        virtualKeyboardEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(virtualKeyboardEventListenerInterface, "onVirtualKeyboardEvent"))(virtualKeyboardEventListenerInterface, ((VirtualKeyboardEvent)(eventObject)));
   }
   virtual void open()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Thread_sleep_1(120);
            this.fireEvent(this.SHOW_EVENT);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("open"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void close()
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Thread_sleep_1(120);
            this.fireEvent(this.HIDE_EVENT);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

VirtualKeyboardEventHandler VirtualKeyboardEventHandler_gameKeyEventHandler;

void VirtualKeyboardEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VirtualKeyboardEventHandler_gameKeyEventHandler = (VirtualKeyboardEventHandler { }).jinit_VirtualKeyboardEventHandler_0();
}

VirtualKeyboardEventHandler VirtualKeyboardEventHandler_getInstance()
{
        return (VirtualKeyboardEventHandler_jclinit(), VirtualKeyboardEventHandler_gameKeyEventHandler);
}


