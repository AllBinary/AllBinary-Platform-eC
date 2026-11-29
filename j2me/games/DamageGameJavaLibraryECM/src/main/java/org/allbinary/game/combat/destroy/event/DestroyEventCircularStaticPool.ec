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
import "AllBinaryEventCircularPool"
import "DestroyEventFactory"
import "AllBinaryGameCanvas"
import "DestroyedEvent"
import "AllBinaryLayer"

public class DestroyEventCircularStaticPool : JObject
{
public:
   AllBinaryEventCircularPool EVENT_POOL;

   void jfields_DestroyEventCircularStaticPool()
   {
    this.EVENT_POOL = (AllBinaryEventCircularPool { }).jinit_AllBinaryEventCircularPool_1(20);
   }
   DestroyEventCircularStaticPool jinit_DestroyEventCircularStaticPool_0()
   {
      jinit_JObject_0();
      jfields_DestroyEventCircularStaticPool();
      {
      }
      return this;
   }
   virtual void init(AllBinaryGameCanvas combatGameCanvas)
   {
        this.EVENT_POOL.initAllBinaryEventCircularPool((DestroyEventFactory { }).jinit_DestroyEventFactory_1(combatGameCanvas));
   }
   virtual DestroyedEvent getInstanceForLayer(AllBinaryLayer layerInterface)
   {
        DestroyedEvent destroyedEvent;
        destroyedEvent = ((DestroyedEvent)(this.EVENT_POOL.getNextInstance()));
        destroyedEvent.setLayerInterfaceForCircularStaticPool(layerInterface);
        return destroyedEvent;
   }
};

DestroyEventCircularStaticPool DestroyEventCircularStaticPool_instance;

void DestroyEventCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DestroyEventCircularStaticPool_instance = (DestroyEventCircularStaticPool { }).jinit_DestroyEventCircularStaticPool_0();
}

DestroyEventCircularStaticPool DestroyEventCircularStaticPool_getInstance()
{
        return (DestroyEventCircularStaticPool_jclinit(), DestroyEventCircularStaticPool_instance);
}


