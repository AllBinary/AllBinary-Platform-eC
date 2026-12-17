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
// package org.allbinary.game.combat.destroy.event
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
import "CollidableDestroyableDamageableLayer"
import "EventListenerInterface"
import "DestroyedEvent"
import "EventStrings"
import "AllBinaryEventObject"
import "DestroyedEventListenerInterface"

public class DestroyedEventHandler : BasicEventHandler
{
public:
   BasicArrayList list;

   void jfields_DestroyedEventHandler()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   DestroyedEventHandler jinit_DestroyedEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      jfields_DestroyedEventHandler();
      {
      }
      return this;
   }
   virtual void addListener(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
   {
        if (!this.list.contains(collidableDestroyableDamageableLayer)) {
            this.list.add(collidableDestroyableDamageableLayer);
        }
   }
   virtual void removeAllListeners()
   {
        this.list.clear();
        BasicEventHandler::removeAllListeners();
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
                CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
                collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
                collidableDestroyableDamageableLayer.onDestroyed(((DestroyedEvent)(eventObject)));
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
        JObject destroyedEventListenerInterface;
        destroyedEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(destroyedEventListenerInterface, "onDestroyed"))(destroyedEventListenerInterface, ((DestroyedEvent)(eventObject)));
   }
};

DestroyedEventHandler DestroyedEventHandler_instance;

void DestroyedEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DestroyedEventHandler_instance = (DestroyedEventHandler { }).jinit_DestroyedEventHandler_0();
}

// synchronized
DestroyedEventHandler DestroyedEventHandler_getInstance()
{
        return (DestroyedEventHandler_jclinit(), DestroyedEventHandler_instance);
}


