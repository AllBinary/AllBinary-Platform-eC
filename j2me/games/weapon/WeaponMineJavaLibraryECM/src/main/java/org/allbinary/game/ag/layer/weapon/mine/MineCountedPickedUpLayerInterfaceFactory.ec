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
// package org.allbinary.game.ag.layer.weapon.mine
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CountedPickedUpLayerInterfaceFactory"
import "MineLayerCircularStaticPool"
import "WeaponLayerCircularPool"
import "PickedUpLayerInterfaceFactoryInterface"
import "PickedUpLayerTypeFactory"
import "IconLayerFactory"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "MineWeaponResources"
import "WeaponProperties"
import "SmallIntegerSingletonFactory"
import "AllBinaryLayer"
import "ScoreableInterface"
import "ABHashtable"

public class MineCountedPickedUpLayerInterfaceFactory : CountedPickedUpLayerInterfaceFactory
{
public:
   WeaponLayerCircularPool weaponLayerCircularStaticPool;
   WeaponProperties weaponProperties;
   SmallIntegerSingletonFactory smallIntegerSingletonFactory;

   void jfields_MineCountedPickedUpLayerInterfaceFactory()
   {
    this.weaponLayerCircularStaticPool = MineLayerCircularStaticPool_getInstance();
    this.weaponProperties = (WeaponProperties { }).jinit_WeaponProperties_5(-1LL, -1LL, 0, 8000, ((short) 10));
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
   }
   MineCountedPickedUpLayerInterfaceFactory jinit_MineCountedPickedUpLayerInterfaceFactory_0()
   {
      PickedUpLayerTypeFactory jtemp1;
      JObject jtemp2;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp3;
      MineWeaponResources jtemp4;
      JObject jtemp5;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp6;
      MineWeaponResources jtemp7;
      {
        jtemp4 = MineWeaponResources_getInstance();
        jtemp3 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp7 = MineWeaponResources_getInstance();
        jtemp2 = jtemp3.get_(jtemp4.DROP_ICON_RESOURCE);
        jtemp6 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp1 = PickedUpLayerTypeFactory_getInstance();
        jtemp5 = jtemp6.get_(jtemp7.DROP_RESOURCE);
        jinit_CountedPickedUpLayerInterfaceFactory_3(jtemp1.MINE, IconLayerFactory_getInstance3(((Animation)((void * (*)(void *, int))JR_method(jtemp2, "getInstance1"))(jtemp2, 0)), 10, 10), ((Animation)((void * (*)(void *, int))JR_method(jtemp5, "getInstance1"))(jtemp5, 0)));
        jfields_MineCountedPickedUpLayerInterfaceFactory();
      }
      return this;
   }
   virtual int getTotal()
   {
        return 3;
   }
   virtual AllBinaryLayer getNextInstance(ABHashtable hashtable, int x, int y, int z)
   {
        AllBinaryLayer sourceLayerInterface;
        Integer angle;
        JObject scoreableInterface;
        sourceLayerInterface = ((AllBinaryLayer)(hashtable.get_(((JObject)(this.smallIntegerSingletonFactory.getAt(0))))));
        angle = ((Integer)(hashtable.get_(((JObject)(this.smallIntegerSingletonFactory.getAt(1))))));
        scoreableInterface = ((JObject)(sourceLayerInterface));
        return this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(sourceLayerInterface, x, y, z, angle.intValue(), 0, this.weaponProperties, scoreableInterface);
   }
};

JObject MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface;

void MineCountedPickedUpLayerInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY);
}

void MineCountedPickedUpLayerInterfaceFactory_init()
{
        MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface = (MineCountedPickedUpLayerInterfaceFactory { }).jinit_MineCountedPickedUpLayerInterfaceFactory_0();
}

JObject MineCountedPickedUpLayerInterfaceFactory_getInstance()
{
        return (MineCountedPickedUpLayerInterfaceFactory_jclinit(), MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface);
}


