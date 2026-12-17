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
// package org.allbinary.game.input.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "BasicArrayListD"
import "BasicArrayList"
import "PlayerGameInput"
import "EventListenerInterface"
import "EventStrings"
import "UpKeyEventListenerInterface"
import "StringMaker"

public class UpKeyEventHandlerBase : BasicEventHandler
{
public:
   BasicArrayList list;

   void jfields_UpKeyEventHandlerBase()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   UpKeyEventHandlerBase jinit_UpKeyEventHandlerBase_0()
   {
      jinit_BasicEventHandler_0();
      jfields_UpKeyEventHandlerBase();
      {
      }
      return this;
   }
   virtual void addListener(PlayerGameInput playerGameInput)
   {
        if (!this.list.contains(playerGameInput)) {
            this.list.add(playerGameInput);
        }
   }
   virtual void removeAllListeners()
   {
        this.list.clear();
        BasicEventHandler::removeAllListeners();
   }
   virtual void removeListenerSingleThreaded(JObject eventListenerInterface)
   {
        this.list.remove(eventListenerInterface);
        BasicEventHandler::removeListenerSingleThreaded(eventListenerInterface);
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
        this.list.remove(eventListenerInterface);
        BasicEventHandler::removeListener(eventListenerInterface);
   }
   virtual void fireEventForInteger(Integer eventObject)
   {
      EventStrings jtemp1;
      EventStrings jtemp3;
        int index;
        JObject eventListenerInterface;
        
        { int index; for (index = this.list.size(); --index >= 0; ) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                PlayerGameInput playerGameInput;
                playerGameInput = ((PlayerGameInput)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
                playerGameInput.onUpKeyEvent(eventObject);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                jtemp1 = EventStrings_getInstance();
                this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp1.FIRE_EVENT, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        } }
        index = 0;
        eventListenerInterface = null;
        while (index < this.eventListenerInterfaceList.size()) {
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                eventListenerInterface = ((JObject)(this.eventListenerInterfaceList.get_(index)));
                this.processForInteger(eventObject, eventListenerInterface);
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                jtemp3 = EventStrings_getInstance();
                this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp3.FIRE_EVENT, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            index++;
        }
   }
   virtual void processForInteger(Integer eventObject, JObject eventListenerInterface)
   {
        JObject upKeyEventListenerInterface;
        upKeyEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(upKeyEventListenerInterface, "onUpKeyEvent"))(upKeyEventListenerInterface, eventObject);
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(BasicEventHandler::toString());
        stringBuffer.append((UpKeyEventHandlerBase_jclinit(), UpKeyEventHandlerBase_TOTAL_LISTENERS));
        stringBuffer.appendint(this.list.size());
        { int index; for (index = 0; index < this.list.size(); index++) {
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                JObject eventListenerInterface;
                eventListenerInterface = ((JObject)(this.list.get_(index)));
                stringBuffer.append((UpKeyEventHandlerBase_jclinit(), UpKeyEventHandlerBase_LISTENER_LABEL));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(eventListenerInterface, "toString"))(eventListenerInterface)));
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(Exception))) {
                Exception e = (Exception)jcaught3;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
        } }
        return stringBuffer.toString();
   }
};

JString UpKeyEventHandlerBase_TOTAL_LISTENERS;
JString UpKeyEventHandlerBase_LISTENER_LABEL;

void UpKeyEventHandlerBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UpKeyEventHandlerBase_TOTAL_LISTENERS = JR_lit(" Total PlayerGameInput Listeners: ");
   
   UpKeyEventHandlerBase_LISTENER_LABEL = JR_lit(" PlayerGameInput Listener: ");
}


