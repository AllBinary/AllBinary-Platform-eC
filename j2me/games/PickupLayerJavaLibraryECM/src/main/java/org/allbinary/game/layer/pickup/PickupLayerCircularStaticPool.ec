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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerCircularPool"
import "PickupLayer"
import "PickedUpLayerInterface"
import "PickedUpLayerInterfaceFactoryInterface"

public class PickupLayerCircularStaticPool : AllBinaryLayerCircularPool
{
public:
   PickupLayerCircularStaticPool jinit_PickupLayerCircularStaticPool_0()
   {
      jinit_AllBinaryLayerCircularPool_0();
      {
      }
      return this;
   }
   virtual JObject getInstanceXYZ(JObject pickedUpLayerInterfaceFactoryInterface, int x, int y, int z)
   {
        PickupLayer pickupLayer;
        pickupLayer = ((PickupLayer)(this.getNextInstance()));
        pickupLayer.initXYZ(x, y, z);
        pickupLayer.init(pickedUpLayerInterfaceFactoryInterface, ((Animation)((void * (*)(void *))JR_method(pickedUpLayerInterfaceFactoryInterface, "getAnimationInterface"))(pickedUpLayerInterfaceFactoryInterface)));
        return pickupLayer;
   }
};

PickupLayerCircularStaticPool PickupLayerCircularStaticPool_SINGLETON;

void PickupLayerCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PickupLayerCircularStaticPool_SINGLETON = (PickupLayerCircularStaticPool { }).jinit_PickupLayerCircularStaticPool_0();
}

PickupLayerCircularStaticPool PickupLayerCircularStaticPool_getInstance()
{
        return (PickupLayerCircularStaticPool_jclinit(), PickupLayerCircularStaticPool_SINGLETON);
}


