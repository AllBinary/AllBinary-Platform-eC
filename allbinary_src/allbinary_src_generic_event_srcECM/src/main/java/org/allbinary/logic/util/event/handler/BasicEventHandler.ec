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
import "BasicArrayList"
import "BasicArrayListD"
import "StringMaker"
import "EventListenerInterface"
import "StringUtil"
import "CommonStrings"
import "EventStrings"
import "AllBinaryEventObject"

public class BasicEventHandler : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList eventListenerInterfaceList;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicEventHandlerInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicEventHandler()
   {
    this.logUtil = LogUtil_getInstance();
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
   virtual JString toString()
   {
      StringUtil jtemp1;
        StringMaker stringBuffer;
        JString LISTENER;
        JObject eventListenerInterface;
        int index;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        LISTENER = JR_lit(" Listener: ");
        stringBuffer.append(JR_lit("Total Listeners: "));
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        eventListenerInterface = null;
        index = 0;
        while (index < this.eventListenerInterfaceList.size()) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                eventListenerInterface = ((JObject)(this.eventListenerInterfaceList.objectArray[JR_index((void *)(this.eventListenerInterfaceList.objectArray), index)]));
                stringBuffer.append(LISTENER);
                jtemp1 = StringUtil_getInstance();
                stringBuffer.append(jtemp1.toString1(eventListenerInterface));
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
            index++;
        }
        return stringBuffer.toString();
   }
   virtual void removeAllListeners()
   {
        this.eventListenerInterfaceList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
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
      EventStrings jtemp2;
        int index;
        JObject eventListenerInterface;
        index = 0;
        eventListenerInterface = null;
        while (index < this.eventListenerInterfaceList.size()) {
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                eventListenerInterface = ((JObject)(this.eventListenerInterfaceList.objectArray[JR_index((void *)(this.eventListenerInterfaceList.objectArray), index)]));
                this.process(eventObject, eventListenerInterface);
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                jtemp2 = EventStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, jtemp2.FIRE_EVENT, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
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
};

JString BasicEventHandler_PERFORMANCE_MESSAGE;

void BasicEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicEventHandler_PERFORMANCE_MESSAGE = JR_lit("Use Custom onEvent Methods for needed optimization");
}


