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
import "CollidableDestroyableDamageableBehavior"
import "NullUtil"
import "CollisionHelper"
import "CollidableHelperFactory"
import "AllBinaryLayer"
import "CollidableCompositeLayer"
import "CollidableInterfaceCompositeInterface"
import "DamageableInterface"
import "CollisionTypeFactory"
import "CollisionType"

public class CollidableWeaponBehavior : CollidableDestroyableDamageableBehavior
{
public:
   bool collided;
   CollisionHelper collisionHelper;
   CollidableWeaponBehavior jinit_CollidableWeaponBehavior_1(bool collidable)
   {
      {
        jinit_CollidableDestroyableDamageableBehavior_1(collidable);
        this.setCollided(false);
        this.setCollidable(true);
        this.collisionHelper = CollidableHelperFactory_getInstance();
      }
      return this;
   }
   virtual void init(AllBinaryLayer sourceLayerInterface)
   {
        this.setCollided(false);
        this.collisionHelper.setOwnerLayerInterface(sourceLayerInterface);
   }
   virtual bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
   {
        if (this.collisionHelper.isCollidable(collisionLayer)) {
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
                return CollidableDestroyableDamageableBehavior::isCollision(ownerLayer, collisionLayer);
            }
        }
        return false;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
   {
        CollidableDestroyableDamageableBehavior::collide(ownerLayer, collisionLayer);
        this.collided = true;
   }
   virtual bool isCollisionInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        if (this.collisionHelper.isCollidable(((CollidableCompositeLayer)(collidableInterfaceCompositeInterface)))) {
            AllBinaryLayer layerInterface;
            layerInterface = ((AllBinaryLayer)(collidableInterfaceCompositeInterface));
            if (ownerLayer.getGroupInterface()[0] != layerInterface.getGroupInterface()[0]) {
                if (this.layerCollisionUtil.isCollision(ownerLayer, layerInterface)) {
                    return true;
                }
            }
        }
        return false;
   }
   virtual void collideInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        JObject ownerDamageableInterface;
        JObject damageableInterface;
        ownerDamageableInterface = ((JObject)(ownerLayer));
        damageableInterface = ((JObject)(collidableInterfaceCompositeInterface));
        this.damageUtil.process(ownerDamageableInterface, damageableInterface);
        this.collided = true;
   }
   virtual CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
   {
      CollisionTypeFactory jtemp3;
        jtemp3 = CollisionTypeFactory_getInstance();
        return jtemp3.COLLISION;
   }
   virtual bool isCollided()
   {
        return this.collided;
   }
   void setCollided(bool collided)
   {
        this.collided = collided;
   }
};

JObject CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIOR;

void CollidableWeaponBehavior_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIOR = jtemp1.NULL_OBJECT;
}

CollidableWeaponBehavior CollidableWeaponBehavior_getNullInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((CollidableWeaponBehavior_jclinit(), CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIOR) == jtemp2.NULL_OBJECT) {
            CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIOR = (CollidableWeaponBehavior { }).jinit_CollidableWeaponBehavior_1(false);
        }
        return ((CollidableWeaponBehavior)((CollidableWeaponBehavior_jclinit(), CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIOR)));
}


