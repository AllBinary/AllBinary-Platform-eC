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
// package org.allbinary.game.tracking
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventCircularPool"
import "TrackingEventFactory"
import "TrackingEvent"
import "AllBinaryLayer"

public class TrackingEventCircularStaticPool : JObject
{
public:
   AllBinaryEventCircularPool EVENT_POOL;

   void jfields_TrackingEventCircularStaticPool()
   {
    this.EVENT_POOL = (AllBinaryEventCircularPool { }).jinit_AllBinaryEventCircularPool_1(20);
   }

   TrackingEventCircularStaticPool jinit_TrackingEventCircularStaticPool_0()
   {
      jinit_JObject_0();
      jfields_TrackingEventCircularStaticPool();
      return this;
   }
   virtual void init()
   {
        this.EVENT_POOL.initAllBinaryEventCircularPool((TrackingEventFactory { }).jinit_TrackingEventFactory_0());
   }
   virtual TrackingEvent getNextInstance(AllBinaryLayer layerInterface)
   {
        TrackingEvent trackingEvent;
        trackingEvent = ((TrackingEvent)(this.EVENT_POOL.getNextInstance()));
        trackingEvent.setLayerInterfaceForCircularStaticPool(layerInterface);
        return trackingEvent;
   }
};

TrackingEventCircularStaticPool TrackingEventCircularStaticPool_instance;

void TrackingEventCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TrackingEventCircularStaticPool_instance = (TrackingEventCircularStaticPool { }).jinit_TrackingEventCircularStaticPool_0();
}

TrackingEventCircularStaticPool TrackingEventCircularStaticPool_getInstance()
{
        return (TrackingEventCircularStaticPool_jclinit(), TrackingEventCircularStaticPool_instance);
}


