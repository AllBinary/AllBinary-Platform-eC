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
import "WeaponLayerCircularPool"
import "Animation"
import "AllBinaryLayer"
import "WeaponProperties"
import "ScoreableInterface"
import "RelativeRelationship"
import "AngleFactory"
import "WeaponLayer"
import "AllBinaryLayerManager"

public class ArcedMultiBeamWeaponPart : BasicWeaponPart
{
public:
   WeaponLayerCircularPool weaponLayerCircularStaticPool;
   int total;
   int TOTAL_ANGLE;

   void jfields_ArcedMultiBeamWeaponPart()
   {
      AngleFactory jtemp1;
    jtemp1 = AngleFactory_getInstance();
    this.TOTAL_ANGLE = ((int) jtemp1.TOTAL_ANGLE);
   }
   ArcedMultiBeamWeaponPart jinit_ArcedMultiBeamWeaponPart_7(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool, int total, WeaponProperties weaponProperties, JObject scoreableInterface, RelativeRelationship relativeRelationship)
   {
      {
        jinit_BasicWeaponPart_5(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        jfields_ArcedMultiBeamWeaponPart();
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
      }
      return this;
   }
   virtual void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, JObject scoreableInterface)
   {
        short increment;
        short minAngle;
        int next;
        WeaponLayer weaponLayer;
        increment = ((short) ((this.total - 1) / this.TOTAL_ANGLE));
        minAngle = ((short) (((int) angle) - ((((int) increment) * this.total) >> 1)));
        next = 0;
        weaponLayer = null;
        { int index; for (index = 0; index < this.total; index++) {
            weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(this.getOwnerLayerInterface(), this.relativeRelationship.getX(), this.relativeRelationship.getY(), 0, (minAngle + increment), ((int) otherAngle), weaponProperties, scoreableInterface);
            allbinaryLayerManager.append_1_AllBinaryLayer(weaponLayer);
            next += ((int) increment);
        } }
   }
};


void ArcedMultiBeamWeaponPart_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


