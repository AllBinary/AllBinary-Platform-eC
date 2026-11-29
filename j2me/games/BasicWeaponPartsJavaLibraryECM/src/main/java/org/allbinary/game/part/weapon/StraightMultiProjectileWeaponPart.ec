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
import "NoDecimalTrigTable"
import "WeaponLayer"
import "AllBinaryLayerManager"

public class StraightMultiProjectileWeaponPart : BasicWeaponPart
{
public:
   WeaponLayerCircularPool weaponLayerCircularStaticPool;
   int total;
   NoDecimalTrigTable noDecimalTrigTable;

   void jfields_StraightMultiProjectileWeaponPart()
   {
    this.noDecimalTrigTable = NoDecimalTrigTable_getInstance();
   }
   StraightMultiProjectileWeaponPart jinit_StraightMultiProjectileWeaponPart_7(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool, int total, WeaponProperties weaponProperties, JObject scoreableInterface, RelativeRelationship relativeRelationship)
   {
      {
        jinit_BasicWeaponPart_5(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        jfields_StraightMultiProjectileWeaponPart();
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
      }
      return this;
   }
   virtual void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, JObject scoreableInterface)
   {
        AllBinaryLayer sourceLayerInterface;
        int reducedWidth;
        int halfWidth;
        int x;
        int y;
        int64 sine;
        int beamX;
        int64 cosine;
        int beamY;
        WeaponLayer weaponLayer;
        int increment;
        int next;
        sourceLayerInterface = this.getOwnerLayerInterface();
        reducedWidth = (sourceLayerInterface.getWidth() * 8 / 10);
        halfWidth = (reducedWidth >> 1);
        x = this.relativeRelationship.getX();
        y = this.relativeRelationship.getY();
        sine = 0;
        beamX = 0;
        cosine = 0;
        beamY = 0;
        weaponLayer = null;
        increment = reducedWidth / (this.total - 1);
        next = -halfWidth;
        { int index; for (index = 0; index < this.total; index++) {
            sine = (((int64) next) * this.noDecimalTrigTable.sin(((int) angle)));
            beamX = ((int) (sine / ((int64) this.noDecimalTrigTable.SCALE)));
            cosine = (((int64) next) * this.noDecimalTrigTable.cos(((int) angle)));
            beamY = -((int) (cosine / ((int64) this.noDecimalTrigTable.SCALE)));
            weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(sourceLayerInterface, x + beamX, y + beamY, 0, ((int) angle), ((int) otherAngle), weaponProperties, scoreableInterface);
            allbinaryLayerManager.append_1_AllBinaryLayer(weaponLayer);
            next += increment;
        } }
   }
};


void StraightMultiProjectileWeaponPart_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

StraightMultiProjectileWeaponPart StraightMultiProjectileWeaponPart_createStraightMultiProjectileWeaponPart(Animation animationInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool)
{
        return (StraightMultiProjectileWeaponPart { }).jinit_StraightMultiProjectileWeaponPart_7(animationInterface, (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER), weaponLayerCircularStaticPool, 2, (WeaponProperties_jclinit(), WeaponProperties_NULL_WEAPON_PROPERTIES), NoScoreable_getInstance(), (RelativeRelationship_jclinit(), RelativeRelationship_NULL_RELATIVE_RELATIONSHIP));
}


