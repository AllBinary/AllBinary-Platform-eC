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
// package org.allbinary.game.ag.layer.pickup.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerCircularPool"
import "AllBinaryLayerFactoryInterface"
import "HealLayer"
import "HealthInterfaceCompositeInterface"
import "HealthInterface"
import "AllBinaryLayer"

public class HealLayerCircularStaticPool : AllBinaryLayerCircularPool
{
public:
   HealLayerCircularStaticPool jinit_HealLayerCircularStaticPool_2(JObject allbinaryLayerFactoryInterface, int total)
   {
      jinit_AllBinaryLayerCircularPool_0();
      {
        AllBinaryLayerCircularPool::initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface, total);
      }
      return this;
   }
   virtual void visit(AllBinaryLayer sourceLayerInterface)
   {
        HealLayer healLayer;
        JObject healthInterfaceCompositeInterface;
        JObject healthInterface;
        healLayer = ((HealLayer)(this.getNextInstance()));
        healthInterfaceCompositeInterface = ((JObject)(sourceLayerInterface));
        healthInterface = ((Health)((void * (*)(void *))JR_method(healthInterfaceCompositeInterface, "getHealthInterface"))(healthInterfaceCompositeInterface));
        healLayer.visit(healthInterface);
   }
};


void HealLayerCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


