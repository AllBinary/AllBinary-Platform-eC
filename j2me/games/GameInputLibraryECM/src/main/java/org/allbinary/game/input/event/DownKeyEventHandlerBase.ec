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
import "GameKeyEvent"
import "DownKeyEventListenerInterface"
import "StringMaker"

public class DownKeyEventHandlerBase : BasicEventHandler
{
public:
   BasicArrayList list;

   void jfields_DownKeyEventHandlerBase()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   DownKeyEventHandlerBase jinit_DownKeyEventHandlerBase_0()
   {
      jinit_BasicEventHandler_0();
      jfields_DownKeyEventHandlerBase();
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
   virtual void fireEventI(Integer eventObject)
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
                playerGameInput.onDownKey(eventObject);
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
                this.processI(eventObject, eventListenerInterface);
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
   virtual void fireEventForGameKeyEvent(GameKeyEvent eventObject)
   {
      EventStrings jtemp4;
      EventStrings jtemp6;
        int size;
        int index;
        JObject eventListenerInterface;
        size = this.list.size();
        
        { int index; for (index = size; --index >= 0; ) {
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                PlayerGameInput playerGameInput;
                playerGameInput = ((PlayerGameInput)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
                playerGameInput.onDownKeyEvent(eventObject);
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(Exception))) {
                Exception e = (Exception)jcaught3;
                jtemp4 = EventStrings_getInstance();
                this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp4.FIRE_EVENT, e);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
        } }
        index = 0;
        eventListenerInterface = null;
        while (index < this.eventListenerInterfaceList.size()) {
            {
                JR_Frame jtry4;
                Throwable jrethrow4 = null;
                JR_push(&jtry4);
                if (setjmp(jtry4.buf) == 0) {
                eventListenerInterface = ((JObject)(this.eventListenerInterfaceList.get_(index)));
                this.processEvent(eventObject, eventListenerInterface);
                JR_pop(&jtry4);
                } else {
                Throwable jcaught4 = jtry4.exception;
                if (JR_isA(jcaught4, class(Exception))) {
                Exception e = (Exception)jcaught4;
                jtemp6 = EventStrings_getInstance();
                this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp6.FIRE_EVENT, e);
                }
                else jrethrow4 = jcaught4;
                }
                if (jrethrow4 != null) JR_throw(jrethrow4);
            }
            index++;
        }
   }
   virtual void processI(Integer eventObject, JObject eventListenerInterface)
   {
        JObject downKeyEventListenerInterface;
        downKeyEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(downKeyEventListenerInterface, "onDownKey"))(downKeyEventListenerInterface, eventObject);
   }
   virtual void processEvent(GameKeyEvent eventObject, JObject eventListenerInterface)
   {
        JObject downKeyEventListenerInterface;
        downKeyEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(downKeyEventListenerInterface, "onDownKeyEvent"))(downKeyEventListenerInterface, eventObject);
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        JObject eventListenerInterface;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(BasicEventHandler::toString());
        stringBuffer.append((DownKeyEventHandlerBase_jclinit(), DownKeyEventHandlerBase_TOTAL_LISTENERS));
        stringBuffer.appendint(this.list.size());
        eventListenerInterface = null;
        { int index; for (index = 0; index < this.list.size(); index++) {
            {
                JR_Frame jtry5;
                Throwable jrethrow5 = null;
                JR_push(&jtry5);
                if (setjmp(jtry5.buf) == 0) {
                eventListenerInterface = ((JObject)(this.list.get_(index)));
                stringBuffer.append((DownKeyEventHandlerBase_jclinit(), DownKeyEventHandlerBase_LISTENER_LABEL));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(eventListenerInterface, "toString"))(eventListenerInterface)));
                JR_pop(&jtry5);
                } else {
                Throwable jcaught5 = jtry5.exception;
                if (JR_isA(jcaught5, class(Exception))) {
                Exception e = (Exception)jcaught5;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
                }
                else jrethrow5 = jcaught5;
                }
                if (jrethrow5 != null) JR_throw(jrethrow5);
            }
        } }
        return stringBuffer.toString();
   }
};

JString DownKeyEventHandlerBase_TOTAL_LISTENERS;
JString DownKeyEventHandlerBase_LISTENER_LABEL;

void DownKeyEventHandlerBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DownKeyEventHandlerBase_TOTAL_LISTENERS = JR_lit(" Total PlayerGameInput Listeners: ");
   
   DownKeyEventHandlerBase_LISTENER_LABEL = JR_lit(" PlayerGameInput Listener: ");
}


