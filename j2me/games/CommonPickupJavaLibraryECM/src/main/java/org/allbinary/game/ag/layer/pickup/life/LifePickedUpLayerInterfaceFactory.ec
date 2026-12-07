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
import "PickedUpLayerInterfaceFactory"
import "PickupProcessorInterface"
import "CountedPickedUpLayerInterfaceFactory"
import "PickedUpLayerInterfaceFactoryInterface"
import "LifeLayerCircularStaticPool"
import "LifeLayerFactory"
import "PickedUpLayerTypeFactory"
import "IconLayerFactory"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "LifeResources"
import "AllBinaryLayer"

public class LifePickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory
{
public:
   LifeLayerCircularStaticPool pool;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PickupProcessorInterface") || PickedUpLayerInterfaceFactory::jimplements(jname);
   }

   void jfields_LifePickedUpLayerInterfaceFactory()
   {
    this.pool = (LifeLayerCircularStaticPool { }).jinit_LifeLayerCircularStaticPool_2((LifeLayerFactory { }).jinit_LifeLayerFactory_0(), 1);
   }
   LifePickedUpLayerInterfaceFactory jinit_LifePickedUpLayerInterfaceFactory_0()
   {
      PickedUpLayerTypeFactory jtemp1;
      JObject jtemp2;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp3;
      LifeResources jtemp4;
      JObject jtemp5;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp6;
      LifeResources jtemp7;
      {
        jtemp4 = LifeResources_getInstance();
        jtemp3 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp7 = LifeResources_getInstance();
        jtemp2 = jtemp3.get_(jtemp4.RESOURCE);
        jtemp6 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp1 = PickedUpLayerTypeFactory_getInstance();
        jtemp5 = jtemp6.get_(jtemp7.RESOURCE);
        jinit_PickedUpLayerInterfaceFactory_3(jtemp1.LIFE, IconLayerFactory_getInstance3(((Animation)((void * (*)(void *, int))JR_method(jtemp2, "getInstance1"))(jtemp2, 0)), 10, 10), ((Animation)((void * (*)(void *, int))JR_method(jtemp5, "getInstance1"))(jtemp5, 0)));
        jfields_LifePickedUpLayerInterfaceFactory();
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

JObject LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface;

void LifePickedUpLayerInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY);
}

void LifePickedUpLayerInterfaceFactory_init()
{
        LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (LifePickedUpLayerInterfaceFactory { }).jinit_LifePickedUpLayerInterfaceFactory_0();
}

JObject LifePickedUpLayerInterfaceFactory_getInstance()
{
        return (LifePickedUpLayerInterfaceFactory_jclinit(), LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface);
}


