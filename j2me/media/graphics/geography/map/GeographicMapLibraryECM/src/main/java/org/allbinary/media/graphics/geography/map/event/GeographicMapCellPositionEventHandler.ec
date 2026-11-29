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
// package org.allbinary.media.graphics.geography.map.event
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
import "MiniMapLayer"
import "EventListenerInterface"
import "GeographicMapCellPositionEvent"
import "EventStrings"
import "AllBinaryEventObject"
import "GeographicMapCellPositionEventListenerInterface"

public class GeographicMapCellPositionEventHandler : BasicEventHandler
{
public:
   BasicArrayList list;

   void jfields_GeographicMapCellPositionEventHandler()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   GeographicMapCellPositionEventHandler jinit_GeographicMapCellPositionEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      jfields_GeographicMapCellPositionEventHandler();
      {
      }
      return this;
   }
   virtual void addListener(MiniMapLayer miniMapLayer)
   {
        if (!this.list.contains(miniMapLayer)) {
            this.list.add(miniMapLayer);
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
      int jtemp2;
        index--; jtemp2 = index;
        { int index; for (index = this.list.size(); jtemp2 >= 0; ) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                MiniMapLayer miniMapLayer;
                miniMapLayer = ((MiniMapLayer)(this.list.get_(index)));
                miniMapLayer.onGeographicMapCellPositionEvent(((GeographicMapCellPositionEvent)(eventObject)));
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
   virtual void fireRemoveEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp3;
      int jtemp4;
      EventStrings jtemp5;
        BasicArrayList list;
        JObject eventListenerInterface;
        JObject geographicMapCellPositionEventListenerInterface;
        int size;
        list = this.eventListenerInterfaceList;
        index--; jtemp4 = index;
        { int index; for (index = this.list.size(); jtemp4 >= 0; ) {
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                MiniMapLayer miniMapLayer;
                miniMapLayer = ((MiniMapLayer)(this.list.get_(index)));
                miniMapLayer.onRemoveGeographicMapCellPositionEvent(((GeographicMapCellPositionEvent)(eventObject)));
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
        eventListenerInterface = null;
        geographicMapCellPositionEventListenerInterface = null;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                eventListenerInterface = ((JObject)(list.get_(index)));
                geographicMapCellPositionEventListenerInterface = (((JObject)(eventListenerInterface)));
                ((void (*)(void *, void *))JR_method(geographicMapCellPositionEventListenerInterface, "onRemoveGeographicMapCellPositionEvent"))(geographicMapCellPositionEventListenerInterface, ((GeographicMapCellPositionEvent)(eventObject)));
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
        } }
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject geographicMapCellPositionEventListenerInterface;
        geographicMapCellPositionEventListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(geographicMapCellPositionEventListenerInterface, "onGeographicMapCellPositionEvent"))(geographicMapCellPositionEventListenerInterface, ((GeographicMapCellPositionEvent)(eventObject)));
   }
};

GeographicMapCellPositionEventHandler GeographicMapCellPositionEventHandler_instance;

void GeographicMapCellPositionEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapCellPositionEventHandler_instance = (GeographicMapCellPositionEventHandler { }).jinit_GeographicMapCellPositionEventHandler_0();
}

GeographicMapCellPositionEventHandler GeographicMapCellPositionEventHandler_getInstance()
{
        return (GeographicMapCellPositionEventHandler_jclinit(), GeographicMapCellPositionEventHandler_instance);
}


