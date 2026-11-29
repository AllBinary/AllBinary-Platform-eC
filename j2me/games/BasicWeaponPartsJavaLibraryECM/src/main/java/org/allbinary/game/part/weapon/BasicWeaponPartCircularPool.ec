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
// package org.allbinary.game.part.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicWeaponPart"
import "BasicWeaponPartFactoryInterface"
import "AllBinaryLayer"
import "WeaponProperties"
import "ScoreableInterface"
import "RelativeRelationship"

public class BasicWeaponPartCircularPool : JObject
{
public:
   BasicWeaponPart basicWeaponPart;

   void jfields_BasicWeaponPartCircularPool()
   {
    this.basicWeaponPart = (BasicWeaponPart_jclinit(), BasicWeaponPart_NULL_BASIC_WEAPON_PART);
   }

   BasicWeaponPartCircularPool jinit_BasicWeaponPartCircularPool_0()
   {
      jinit_JObject_0();
      jfields_BasicWeaponPartCircularPool();
      return this;
   }
   virtual void init(JObject basicWeaponPartFactoryInterface)
   {
        this.basicWeaponPart = ((BasicWeaponPart)((void * (*)(void *))JR_method(basicWeaponPartFactoryInterface, "getInstance"))(basicWeaponPartFactoryInterface));
   }
   virtual BasicWeaponPart getInstance4(AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, JObject scoreableInterface, RelativeRelationship relativeRelationship)
   {
        this.basicWeaponPart.init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        return this.basicWeaponPart;
   }
};

BasicWeaponPartCircularPool BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL;

void BasicWeaponPartCircularPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = (BasicWeaponPartCircularPool { }).jinit_BasicWeaponPartCircularPool_0();
}


