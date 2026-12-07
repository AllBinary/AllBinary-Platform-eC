/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableDestroyableDamageableBehavior"
import "CollisionTypeFactory"
import "CollisionType"
import "CollidableCompositeLayer"

public class CollidableRTSBehavior : CollidableDestroyableDamageableBehavior
{
public:
   CollidableRTSBehavior jinit_CollidableRTSBehavior_1(bool collidable)
   {
      {
        jinit_CollidableDestroyableDamageableBehavior_1(collidable);
      }
      return this;
   }
   virtual bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
      CollidableBaseBehavior jtemp1;
        CollisionTypeFactory collisionTypeFactory;
        CollisionType collisionType;
        collisionTypeFactory = CollisionTypeFactory_getInstance();
        jtemp1 = collidableInterfaceCompositeInterface.getCollidableInferface();
        collisionType = jtemp1.getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
        } else if (collisionType == collisionTypeFactory.COLLISION) {
            return CollidableDestroyableDamageableBehavior::isCollision(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            if (collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP() || collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP() || collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2() || collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2()) {
                return false;
            } else {
                return true;
            }
        }
        return false;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
      CollidableBaseBehavior jtemp2;
        CollisionTypeFactory collisionTypeFactory;
        CollisionType collisionType;
        collisionTypeFactory = CollisionTypeFactory_getInstance();
        jtemp2 = collidableInterfaceCompositeInterface.getCollidableInferface();
        collisionType = jtemp2.getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
        } else if (collisionType == collisionTypeFactory.COLLISION) {
            CollidableDestroyableDamageableBehavior::collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideNone(ownerLayer, collidableInterfaceCompositeInterface);
        }
   }
   virtual void collideNone(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterface)
   {
   }
};


void CollidableRTSBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


