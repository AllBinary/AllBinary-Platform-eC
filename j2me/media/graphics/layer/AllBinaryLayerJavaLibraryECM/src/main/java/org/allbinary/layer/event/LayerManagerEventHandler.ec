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
// package org.allbinary.layer.event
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
import "LayerManagerEventListener"
import "EventListenerInterface"
import "LayerManagerEvent"
import "EventStrings"
import "AllBinaryEventObject"
import "LayerManagerEventListenerInterface"

public class LayerManagerEventHandler : BasicEventHandler
{
public:
   BasicArrayList list;
   JString CREATE;
   JString DELETE;

   void jfields_LayerManagerEventHandler()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.CREATE = JR_lit("Create");
    this.DELETE = JR_lit("Delete");
   }
   LayerManagerEventHandler jinit_LayerManagerEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      jfields_LayerManagerEventHandler();
      {
      }
      return this;
   }
   virtual void addListener(LayerManagerEventListener layerManagerEventListener)
   {
        if (!this.list.contains(layerManagerEventListener)) {
            this.list.add(layerManagerEventListener);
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
                LayerManagerEventListener layerManagerEventListener;
                layerManagerEventListener = ((LayerManagerEventListener)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
                layerManagerEventListener.onCreateLayerManagerEvent(((LayerManagerEvent)(eventObject)));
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
   virtual void fireDeleteEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp3;
      EventStrings jtemp5;
        BasicArrayList eventListenerInterfaceList;
        JObject eventListenerInterface;
        JObject layerManagerEventListenerInterface;
        int listenerIndex;
        
        { int index; for (index = this.list.size(); --index >= 0; ) {
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                LayerManagerEventListener layerManagerEventListener;
                layerManagerEventListener = ((LayerManagerEventListener)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
                layerManagerEventListener.onDeleteLayerManagerEvent(((LayerManagerEvent)(eventObject)));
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
        } }
        eventListenerInterfaceList = this.eventListenerInterfaceList;
        eventListenerInterface = null;
        layerManagerEventListenerInterface = null;
        listenerIndex = 0;
        while (listenerIndex < eventListenerInterfaceList.size()) {
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                eventListenerInterface = ((JObject)(eventListenerInterfaceList.objectArray[JR_index((void *)(eventListenerInterfaceList.objectArray), listenerIndex)]));
                layerManagerEventListenerInterface = (((JObject)(eventListenerInterface)));
                ((void (*)(void *, void *))JR_method(layerManagerEventListenerInterface, "onDeleteLayerManagerEvent"))(layerManagerEventListenerInterface, ((LayerManagerEvent)(eventObject)));
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(Exception))) {
                Exception e = (Exception)jcaught3;
                jtemp5 = EventStrings_getInstance();
                this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp5.FIRE_EVENT, e);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
            listenerIndex++;
        }
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject layerManagerEventListenerInterface;
        layerManagerEventListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(layerManagerEventListenerInterface, "onCreateLayerManagerEvent"))(layerManagerEventListenerInterface, ((LayerManagerEvent)(eventObject)));
   }
};

LayerManagerEventHandler LayerManagerEventHandler_instance;

void LayerManagerEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerManagerEventHandler_instance = (LayerManagerEventHandler { }).jinit_LayerManagerEventHandler_0();
}

LayerManagerEventHandler LayerManagerEventHandler_getInstance()
{
        return (LayerManagerEventHandler_jclinit(), LayerManagerEventHandler_instance);
}


