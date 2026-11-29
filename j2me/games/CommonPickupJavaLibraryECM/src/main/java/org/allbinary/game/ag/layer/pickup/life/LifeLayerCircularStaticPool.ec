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
// package org.allbinary.game.ag.layer.pickup.life
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerCircularPool"
import "AllBinaryLayerFactoryInterface"
import "LifeLayer"
import "LifeInterfaceCompositeInterface"
import "Life"
import "AllBinaryLayer"

public class LifeLayerCircularStaticPool : AllBinaryLayerCircularPool
{
public:
   LifeLayerCircularStaticPool jinit_LifeLayerCircularStaticPool_2(JObject allbinaryLayerFactoryInterface, int total)
   {
      jinit_AllBinaryLayerCircularPool_0();
      {
        AllBinaryLayerCircularPool::initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface, total);
      }
      return this;
   }
   virtual void visit(AllBinaryLayer sourceLayerInterface)
   {
        LifeLayer lifeLayer;
        JObject lifeInterfaceCompositeInterface;
        Life lifeInterface;
        lifeLayer = ((LifeLayer)(this.getNextInstance()));
        lifeInterfaceCompositeInterface = ((JObject)(sourceLayerInterface));
        lifeInterface = ((Life)((void * (*)(void *))JR_method(lifeInterfaceCompositeInterface, "getLifeInterface"))(lifeInterfaceCompositeInterface));
        lifeLayer.visit(lifeInterface);
   }
};


void LifeLayerCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


