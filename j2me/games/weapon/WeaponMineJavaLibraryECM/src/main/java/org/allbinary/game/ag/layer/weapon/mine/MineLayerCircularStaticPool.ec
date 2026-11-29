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
import "WeaponLayerCircularPool"
import "MineCountedPickedUpLayerInterfaceFactory"
import "MineLayerFactory"
import "ViewPositionFactoryInterface"

public class MineLayerCircularStaticPool : JObject
{
public:

   MineLayerCircularStaticPool jinit_MineLayerCircularStaticPool_0()
   {
      jinit_JObject_0();
      return this;
   }
};

WeaponLayerCircularPool MineLayerCircularStaticPool_WEAPON_LAYER_CIRCULAR_STATIC_POOL;

void MineLayerCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MineLayerCircularStaticPool_WEAPON_LAYER_CIRCULAR_STATIC_POOL = (WeaponLayerCircularPool { }).jinit_WeaponLayerCircularPool_0();
}

void MineLayerCircularStaticPool_init(JObject viewPositionFactoryInterface)
{
        MineCountedPickedUpLayerInterfaceFactory_init();
        (MineLayerCircularStaticPool_jclinit(), MineLayerCircularStaticPool_WEAPON_LAYER_CIRCULAR_STATIC_POOL).initAllBinaryLayerCircularPool((MineLayerFactory { }).jinit_MineLayerFactory_1(viewPositionFactoryInterface), 20);
}

WeaponLayerCircularPool MineLayerCircularStaticPool_getInstance()
{
        return (MineLayerCircularStaticPool_jclinit(), MineLayerCircularStaticPool_WEAPON_LAYER_CIRCULAR_STATIC_POOL);
}


