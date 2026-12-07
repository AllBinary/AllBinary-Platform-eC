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
// package org.allbinary.game.ag.layer.pickup.points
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
import "PointsLayerCircularStaticPool"
import "PointsLayerFactory"
import "GameConfigurationUtil"
import "PickedUpLayerTypeFactory"
import "IconLayerFactory"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "PointsResources"
import "AllBinaryLayer"

public class Points30kPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory
{
public:
   PointsLayerCircularStaticPool pool;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PickupProcessorInterface") || PickedUpLayerInterfaceFactory::jimplements(jname);
   }

   void jfields_Points30kPickedUpLayerInterfaceFactory()
   {
      GameConfigurationUtil jtemp1;
    jtemp1 = GameConfigurationUtil_getInstance();
    this.pool = (PointsLayerCircularStaticPool { }).jinit_PointsLayerCircularStaticPool_2((PointsLayerFactory { }).jinit_PointsLayerFactory_1(jtemp1.getCompetitionValue() * 30000), 1);
   }
   Points30kPickedUpLayerInterfaceFactory jinit_Points30kPickedUpLayerInterfaceFactory_0()
   {
      PickedUpLayerTypeFactory jtemp2;
      JObject jtemp3;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp4;
      PointsResources jtemp5;
      JObject jtemp6;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp7;
      PointsResources jtemp8;
      {
        jtemp5 = PointsResources_getInstance();
        jtemp4 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp8 = PointsResources_getInstance();
        jtemp3 = jtemp4.get_(jtemp5.RESOURCE_3);
        jtemp7 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp2 = PickedUpLayerTypeFactory_getInstance();
        jtemp6 = jtemp7.get_(jtemp8.RESOURCE_3);
        jinit_PickedUpLayerInterfaceFactory_3(jtemp2.POINTS, IconLayerFactory_getInstance3(((Animation)((void * (*)(void *, int))JR_method(jtemp3, "getInstance1"))(jtemp3, 0)), 10, 10), ((Animation)((void * (*)(void *, int))JR_method(jtemp6, "getInstance1"))(jtemp6, 0)));
        jfields_Points30kPickedUpLayerInterfaceFactory();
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

JObject Points30kPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface;

void Points30kPickedUpLayerInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Points30kPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY);
}

void Points30kPickedUpLayerInterfaceFactory_init()
{
        Points30kPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (Points30kPickedUpLayerInterfaceFactory { }).jinit_Points30kPickedUpLayerInterfaceFactory_0();
}

JObject Points30kPickedUpLayerInterfaceFactory_getInstance()
{
        return (Points30kPickedUpLayerInterfaceFactory_jclinit(), Points30kPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface);
}


