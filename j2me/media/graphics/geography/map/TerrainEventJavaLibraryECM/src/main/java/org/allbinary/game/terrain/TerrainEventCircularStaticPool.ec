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
import "AllBinaryEventCircularPool"
import "TerrainEventFactory"
import "TerrainEvent"
import "BasicTerrainInfo"

public class TerrainEventCircularStaticPool : JObject
{
public:
   AllBinaryEventCircularPool EVENT_POOL;

   void jfields_TerrainEventCircularStaticPool()
   {
    this.EVENT_POOL = (AllBinaryEventCircularPool { }).jinit_AllBinaryEventCircularPool_1(20);
   }

   TerrainEventCircularStaticPool jinit_TerrainEventCircularStaticPool_0()
   {
      jinit_JObject_0();
      jfields_TerrainEventCircularStaticPool();
      return this;
   }
   virtual void init()
   {
        this.EVENT_POOL.initAllBinaryEventCircularPool((TerrainEventFactory { }).jinit_TerrainEventFactory_0());
   }
   virtual TerrainEvent getNext(BasicTerrainInfo basicTerrainInfo)
   {
        TerrainEvent trackingEvent;
        trackingEvent = ((TerrainEvent)(this.EVENT_POOL.getNextInstance()));
        trackingEvent.setBasicTerrainInfoForCircularStaticPool(basicTerrainInfo);
        return trackingEvent;
   }
};

TerrainEventCircularStaticPool TerrainEventCircularStaticPool_instance;

void TerrainEventCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TerrainEventCircularStaticPool_instance = (TerrainEventCircularStaticPool { }).jinit_TerrainEventCircularStaticPool_0();
}

TerrainEventCircularStaticPool TerrainEventCircularStaticPool_getInstance()
{
        return (TerrainEventCircularStaticPool_jclinit(), TerrainEventCircularStaticPool_instance);
}


