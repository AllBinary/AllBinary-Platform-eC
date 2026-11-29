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
import "CollisionHelper"
import "CollidableHelperFactory"
import "AllBinaryLayer"
import "CollidableCompositeLayer"
import "CollidableInterfaceCompositeInterface"
import "DamageableInterface"
import "CollisionTypeFactory"
import "CollisionType"

public class CollidableDamageWeaponBehavior : CollidableDestroyableDamageableBehavior
{
public:
   bool collided;
   CollisionHelper collisionHelper;
   CollidableDamageWeaponBehavior jinit_CollidableDamageWeaponBehavior_1(bool collidable)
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
        this.damageUtil.process(((JObject)(ownerLayer)), ((JObject)(collidableInterfaceCompositeInterface)));
        this.collided = true;
   }
   virtual CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
   {
      CollisionTypeFactory jtemp1;
        jtemp1 = CollisionTypeFactory_getInstance();
        return jtemp1.COLLISION;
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


void CollidableDamageWeaponBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


