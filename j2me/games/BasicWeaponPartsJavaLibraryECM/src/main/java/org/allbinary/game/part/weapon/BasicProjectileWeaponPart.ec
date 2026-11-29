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
import "AllBinaryLayer"
import "WeaponProperties"
import "NoScoreable"
import "RelativeRelationship"
import "Animation"
import "WeaponLayerCircularPool"
import "ScoreableInterface"
import "WeaponLayer"
import "AllBinaryLayerManager"

public class BasicProjectileWeaponPart : BasicWeaponPart
{
public:
   WeaponLayerCircularPool weaponLayerCircularStaticPool;
   BasicProjectileWeaponPart jinit_BasicProjectileWeaponPart_6(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool, WeaponProperties weaponProperties, JObject scoreableInterface, RelativeRelationship relativeRelationship)
   {
      {
        jinit_BasicWeaponPart_5(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
      }
      return this;
   }
   virtual void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, JObject scoreableInterface)
   {
        WeaponLayer weaponLayer;
        weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(this.getOwnerLayerInterface(), this.relativeRelationship.getX(), this.relativeRelationship.getY(), this.relativeRelationship.getZ(), ((int) angle), ((int) otherAngle), weaponProperties, scoreableInterface);
        allbinaryLayerManager.append_1_AllBinaryLayer(weaponLayer);
   }
};


void BasicProjectileWeaponPart_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicProjectileWeaponPart BasicProjectileWeaponPart_createBasicProjectileWeaponPart(Animation animationInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool)
{
        return (BasicProjectileWeaponPart { }).jinit_BasicProjectileWeaponPart_6(animationInterface, (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER), weaponLayerCircularStaticPool, (WeaponProperties_jclinit(), WeaponProperties_NULL_WEAPON_PROPERTIES), NoScoreable_getInstance(), (RelativeRelationship_jclinit(), RelativeRelationship_NULL_RELATIVE_RELATIONSHIP));
}


