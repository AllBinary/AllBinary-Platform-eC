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
import "GameKeyEvent"
import "EventStrings"
import "AllBinaryEventObject"
import "UpGameKeyEventListenerInterface"
import "StringMaker"

public class UpGameKeyEventHandlerBase : BasicEventHandler
{
public:
   BasicArrayList list;

   void jfields_UpGameKeyEventHandlerBase()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   UpGameKeyEventHandlerBase jinit_UpGameKeyEventHandlerBase_0()
   {
      jinit_BasicEventHandler_0();
      jfields_UpGameKeyEventHandlerBase();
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
   virtual void fireEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        
        { int index; for (index = this.list.size(); --index >= 0; ) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                PlayerGameInput playerGameInput;
                playerGameInput = ((PlayerGameInput)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
                playerGameInput.onUpGameKeyEvent(((GameKeyEvent)(eventObject)));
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
        BasicEventHandler::fireEvent(eventObject);
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject upGameKeyEventListenerInterface;
        upGameKeyEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(upGameKeyEventListenerInterface, "onUpGameKeyEvent"))(upGameKeyEventListenerInterface, ((GameKeyEvent)(eventObject)));
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        size = this.list.size();
        stringBuffer.append(BasicEventHandler::toString());
        stringBuffer.append((UpGameKeyEventHandlerBase_jclinit(), UpGameKeyEventHandlerBase_TOTAL_LISTENERS));
        stringBuffer.appendint(size);
        { int index; for (index = 0; index < size; index++) {
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                JObject eventListenerInterface;
                eventListenerInterface = ((JObject)(this.list.get_(index)));
                stringBuffer.append((UpGameKeyEventHandlerBase_jclinit(), UpGameKeyEventHandlerBase_LISTENER_LABEL));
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
        } }
        return stringBuffer.toString();
   }
};

JString UpGameKeyEventHandlerBase_TOTAL_LISTENERS;
JString UpGameKeyEventHandlerBase_LISTENER_LABEL;

void UpGameKeyEventHandlerBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UpGameKeyEventHandlerBase_TOTAL_LISTENERS = JR_lit(" Total PlayerGameInput Listeners: ");
   
   UpGameKeyEventHandlerBase_LISTENER_LABEL = JR_lit(" PlayerGameInput Listener: ");
}


