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
// package org.allbinary.logic.util.event.handler
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandlerInterface"
import "LogUtil"
import "CommonStrings"
import "EventStrings"
import "BasicArrayList"
import "BasicArrayListD"
import "EventListenerInterface"
import "AllBinaryEventObject"
import "StringMaker"

public class BasicEventHandler : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   EventStrings eventStrings;
   BasicArrayList eventListenerInterfaceList;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicEventHandlerInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicEventHandler()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.eventStrings = EventStrings_getInstance();
   }
   BasicEventHandler jinit_BasicEventHandler_0()
   {
      jinit_JObject_0();
      jfields_BasicEventHandler();
      {
        this.eventListenerInterfaceList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void removeAllListeners()
   {
        this.eventListenerInterfaceList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   virtual void addListeners(BasicArrayList vector)
   {
        JObject eventListenerInterface;
        int size;
        eventListenerInterface = null;
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            eventListenerInterface = ((JObject)(vector.get_(index)));
            this.addListenerInterface(eventListenerInterface);
        } }
   }
   virtual void removeListeners(BasicArrayList vector)
   {
        JObject eventListenerInterface;
        int size;
        eventListenerInterface = null;
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            eventListenerInterface = ((JObject)(vector.get_(index)));
            this.removeListener(eventListenerInterface);
        } }
   }
   virtual void addListenerSingleThreaded(JObject eventListenerInterface)
   {
        if (!this.eventListenerInterfaceList.contains(eventListenerInterface)) {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
   }
   virtual void addListenerInterface(JObject eventListenerInterface)
   {
        if (!this.eventListenerInterfaceList.contains(eventListenerInterface)) {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
   }
   virtual void removeListenerSingleThreaded(JObject eventListenerInterface)
   {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
   }
   virtual void fireEvent(AllBinaryEventObject eventObject)
   {
        JObject eventListenerInterface;
        int index;
        eventListenerInterface = null;
        index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                eventListenerInterface = ((JObject)(this.eventListenerInterfaceList.get_(index)));
                this.process(eventObject, eventListenerInterface);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.eventStrings.FIRE_EVENT, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
            index++;
        }
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        ((void (*)(void *, void *))JR_method(eventListenerInterface, "onEvent"))(eventListenerInterface, eventObject);
   }
   virtual BasicArrayList getEventListenerInterfaceListP()
   {
        return this.eventListenerInterfaceList;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        JObject eventListenerInterface;
        int index;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.eventStrings.TOTAL_LISTENERS);
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        eventListenerInterface = null;
        index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                eventListenerInterface = ((JObject)(this.eventListenerInterfaceList.get_(index)));
                stringBuffer.append(this.eventStrings.LISTENER_LABEL);
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(eventListenerInterface, "toString"))(eventListenerInterface)));
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            index++;
        }
        return stringBuffer.toString();
   }
};


void BasicEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


