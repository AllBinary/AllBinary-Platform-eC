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
// package org.allbinary.game.layer.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CircularIndexUtil"
import "WeaponLayer"

public class WeaponLayerArrayLayerCircularStaticPool : JObject
{
public:
   int MAX;
   CircularIndexUtil circularIndexUtil;
   WeaponLayer * * WEAPONLAYER_ARRAY;
   WeaponLayer * * TWO_WEAPONLAYER_ARRAY;
   WeaponLayer * * THREE_WEAPONLAYER_ARRAY;

   void jfields_WeaponLayerArrayLayerCircularStaticPool()
   {
    this.MAX = 5;
    this.circularIndexUtil = CircularIndexUtil_createInstance(this.MAX);
    this.WEAPONLAYER_ARRAY = ((WeaponLayer * *) JR_newArray(sizeof(WeaponLayer *), this.MAX * 2));
    this.TWO_WEAPONLAYER_ARRAY = ((WeaponLayer * *) JR_newArray(sizeof(WeaponLayer *), this.MAX));
    this.THREE_WEAPONLAYER_ARRAY = ((WeaponLayer * *) JR_newArray(sizeof(WeaponLayer *), this.MAX));
   }

   WeaponLayerArrayLayerCircularStaticPool jinit_WeaponLayerArrayLayerCircularStaticPool_0()
   {
      jinit_JObject_0();
      jfields_WeaponLayerArrayLayerCircularStaticPool();
      return this;
   }
   virtual void init()
   {
        { int index; for (index = 0; index < this.MAX; index++) {
            this.WEAPONLAYER_ARRAY[JR_index((void *)(this.WEAPONLAYER_ARRAY), index)] = ((WeaponLayer *) JR_newArray(sizeof(WeaponLayer), 1));
            this.TWO_WEAPONLAYER_ARRAY[JR_index((void *)(this.TWO_WEAPONLAYER_ARRAY), index)] = ((WeaponLayer *) JR_newArray(sizeof(WeaponLayer), 2));
            this.THREE_WEAPONLAYER_ARRAY[JR_index((void *)(this.THREE_WEAPONLAYER_ARRAY), index)] = ((WeaponLayer *) JR_newArray(sizeof(WeaponLayer), 3));
        } }
        this.WEAPONLAYER_ARRAY = this.WEAPONLAYER_ARRAY;
        this.TWO_WEAPONLAYER_ARRAY = this.TWO_WEAPONLAYER_ARRAY;
        this.THREE_WEAPONLAYER_ARRAY = this.THREE_WEAPONLAYER_ARRAY;
   }
   WeaponLayer * * getWeaponLayerArrays(int size)
   {
        if (size == 1) {
            return this.WEAPONLAYER_ARRAY;
        } else if (size == 2) {
            return this.TWO_WEAPONLAYER_ARRAY;
        } else if (size == 3) {
            return this.THREE_WEAPONLAYER_ARRAY;
        }
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual WeaponLayer * getInstanceArray(int size)
   {
        WeaponLayer * weaponLayerArray;
        weaponLayerArray = this.getWeaponLayerArrays(size)[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        return weaponLayerArray;
   }
};

WeaponLayerArrayLayerCircularStaticPool WeaponLayerArrayLayerCircularStaticPool_instance;

void WeaponLayerArrayLayerCircularStaticPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WeaponLayerArrayLayerCircularStaticPool_instance = (WeaponLayerArrayLayerCircularStaticPool { }).jinit_WeaponLayerArrayLayerCircularStaticPool_0();
}

WeaponLayerArrayLayerCircularStaticPool WeaponLayerArrayLayerCircularStaticPool_getInstance()
{
        return (WeaponLayerArrayLayerCircularStaticPool_jclinit(), WeaponLayerArrayLayerCircularStaticPool_instance);
}


