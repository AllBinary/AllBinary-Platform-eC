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
import "PickedUpLayerInterfaceFactory"
import "PickupProcessorInterface"
import "CountedPickedUpLayerInterfaceFactory"
import "PickedUpLayerInterfaceFactoryInterface"
import "HealLayerCircularStaticPool"
import "HealLayerFactory"
import "PickedUpLayerTypeFactory"
import "IconLayerFactory"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "HealthResources"
import "AllBinaryLayer"

public class HealPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory
{
public:
   HealLayerCircularStaticPool pool;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PickupProcessorInterface") || PickedUpLayerInterfaceFactory::jimplements(jname);
   }

   void jfields_HealPickedUpLayerInterfaceFactory()
   {
    this.pool = (HealLayerCircularStaticPool { }).jinit_HealLayerCircularStaticPool_2((HealLayerFactory { }).jinit_HealLayerFactory_0(), 1);
   }
   HealPickedUpLayerInterfaceFactory jinit_HealPickedUpLayerInterfaceFactory_0()
   {
      PickedUpLayerTypeFactory jtemp1;
      JObject jtemp2;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp3;
      HealthResources jtemp4;
      JObject jtemp5;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp6;
      HealthResources jtemp7;
      {
        jtemp4 = HealthResources_getInstance();
        jtemp3 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp7 = HealthResources_getInstance();
        jtemp2 = jtemp3.get_(jtemp4.RESOURCE);
        jtemp6 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp1 = PickedUpLayerTypeFactory_getInstance();
        jtemp5 = jtemp6.get_(jtemp7.RESOURCE);
        jinit_PickedUpLayerInterfaceFactory_3(jtemp1.HEAL, IconLayerFactory_getInstance3(((Animation)((void * (*)(void *, int))JR_method(jtemp2, "getInstance1"))(jtemp2, 0)), 10, 10), ((Animation)((void * (*)(void *, int))JR_method(jtemp5, "getInstance1"))(jtemp5, 0)));
        jfields_HealPickedUpLayerInterfaceFactory();
      }
      return this;
   }
   virtual int getTotal()
   {
        return 1;
   }
   virtual void process(AllBinaryLayer sourceLayerInterface)
   {
        this.pool.visit(sourceLayerInterface);
   }
};

JObject HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface;

void HealPickedUpLayerInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY);
}

void HealPickedUpLayerInterfaceFactory_init()
{
        HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (HealPickedUpLayerInterfaceFactory { }).jinit_HealPickedUpLayerInterfaceFactory_0();
}

JObject HealPickedUpLayerInterfaceFactory_getInstance()
{
        return (HealPickedUpLayerInterfaceFactory_jclinit(), HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface);
}


