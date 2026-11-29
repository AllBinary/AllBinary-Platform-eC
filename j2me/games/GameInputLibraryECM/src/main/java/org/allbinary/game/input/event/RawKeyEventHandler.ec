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
// package org.allbinary.game.input.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayList"
import "BasicArrayListD"
import "RawKeyEventListener"
import "CommonStrings"
import "EventStrings"
import "StringMaker"

public class RawKeyEventHandler : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList eventListenerInterfaceList;

   void jfields_RawKeyEventHandler()
   {
    this.logUtil = LogUtil_getInstance();
   }
   RawKeyEventHandler jinit_RawKeyEventHandler_0()
   {
      jinit_JObject_0();
      jfields_RawKeyEventHandler();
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
            this.addListener(eventListenerInterface);
        } }
   }
   virtual void addListenerSingleThreaded(JObject eventListenerInterface)
   {
        if (!this.eventListenerInterfaceList.contains(eventListenerInterface)) {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
   }
   virtual void addListener(JObject eventListenerInterface)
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
   virtual void fireEvent(int keyCode, int deviceId, bool repeated)
   {
      EventStrings jtemp1;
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
                this.process(keyCode, deviceId, repeated, eventListenerInterface);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                jtemp1 = EventStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, jtemp1.FIRE_EVENT, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
            index++;
        }
   }
   virtual void process(int keyCode, int deviceId, bool repeated, JObject eventListenerInterface)
   {
        ((void (*)(void *, int, int, bool))JR_method(eventListenerInterface, "onEventRaw"))(eventListenerInterface, keyCode, deviceId, repeated);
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
        stringBuffer.append((RawKeyEventHandler_jclinit(), RawKeyEventHandler_TOTAL_LISTENERS));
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
                stringBuffer.append((RawKeyEventHandler_jclinit(), RawKeyEventHandler_LISTENER_LABEL));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(eventListenerInterface, "toString"))(eventListenerInterface)));
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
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

RawKeyEventHandler RawKeyEventHandler_instance;
JString RawKeyEventHandler_TOTAL_LISTENERS;
JString RawKeyEventHandler_LISTENER_LABEL;

void RawKeyEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RawKeyEventHandler_instance = (RawKeyEventHandler { }).jinit_RawKeyEventHandler_0();
   
   RawKeyEventHandler_TOTAL_LISTENERS = JR_lit("Total Listeners: ");
   
   RawKeyEventHandler_LISTENER_LABEL = JR_lit(" Listener: ");
}

RawKeyEventHandler RawKeyEventHandler_getInstance()
{
        return (RawKeyEventHandler_jclinit(), RawKeyEventHandler_instance);
}


