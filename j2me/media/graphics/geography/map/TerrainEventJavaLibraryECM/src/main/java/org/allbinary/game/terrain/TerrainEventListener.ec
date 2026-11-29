// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TerrainEventListenerInterface"
import "BasicArrayListD"
import "BasicArrayList"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "TerrainEvent"

public class TerrainEventListener : JObject
{
public:
   BasicArrayList list;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TerrainEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_TerrainEventListener()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   TerrainEventListener jinit_TerrainEventListener_0()
   {
      jinit_JObject_0();
      jfields_TerrainEventListener();
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual void onTerrainEvent(TerrainEvent terrainEvent)
   {
        this.list.clear();
        this.list.add(terrainEvent);
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};


void TerrainEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


