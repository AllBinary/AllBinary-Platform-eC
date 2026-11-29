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
// package org.allbinary.game.terrain
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "StdUtil"
import "ABHashtable"
import "BasicArrayListD"
import "BasicArrayList"
import "TerrainEventListener"
import "EventListenerInterface"
import "TerrainEvent"
import "EventStrings"
import "AllBinaryEventObject"
import "TerrainEventListenerInterface"

public class TerrainEventHandler : BasicEventHandler
{
public:
   BasicArrayList list;

   void jfields_TerrainEventHandler()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   TerrainEventHandler jinit_TerrainEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      jfields_TerrainEventHandler();
      {
      }
      return this;
   }
   virtual void addListener(TerrainEventListener terrainEventListener)
   {
        if (!this.list.contains(terrainEventListener)) {
            this.list.add(terrainEventListener);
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
      EventStrings jtemp3;
      int jtemp4;
        index--; jtemp4 = index;
        { int index; for (index = this.list.size(); jtemp4 >= 0; ) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                TerrainEventListener terrainEventListener;
                terrainEventListener = ((TerrainEventListener)(this.list.get_(index)));
                terrainEventListener.onTerrainEvent(((TerrainEvent)(eventObject)));
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                jtemp3 = EventStrings_getInstance();
                this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp3.FIRE_EVENT, e);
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
        JObject terrainEventListenerInterface;
        terrainEventListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(terrainEventListenerInterface, "onTerrainEvent"))(terrainEventListenerInterface, ((TerrainEvent)(eventObject)));
   }
};

ABHashtable TerrainEventHandler_hashtable;

void TerrainEventHandler_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   TerrainEventHandler_hashtable = jtemp1.NULL_TABLE;
}

void TerrainEventHandler_init()
{
      StdUtil jtemp2;
        jtemp2 = StdUtil_getInstance();
        TerrainEventHandler_hashtable = jtemp2.createHashtable();
}

TerrainEventHandler TerrainEventHandler_getInstance1(JObject anyType)
{
        JObject eventHandlerCanBeNull;
        eventHandlerCanBeNull = (TerrainEventHandler_jclinit(), TerrainEventHandler_hashtable).get_(anyType);
        if (eventHandlerCanBeNull == null) {
            eventHandlerCanBeNull = (TerrainEventHandler { }).jinit_TerrainEventHandler_0();
            (TerrainEventHandler_jclinit(), TerrainEventHandler_hashtable).put_2_ObjectObject(anyType, eventHandlerCanBeNull);
        }
        return ((TerrainEventHandler)(eventHandlerCanBeNull));
}


