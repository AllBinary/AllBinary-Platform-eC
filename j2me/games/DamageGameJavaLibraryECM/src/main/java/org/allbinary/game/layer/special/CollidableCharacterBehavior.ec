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
// package org.allbinary.game.layer.special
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
import "CollidableDestroyableDamageableLayer"
import "PickedUpLayerInterface"
import "CollidableCompositeLayer"
import "ForcedLogUtil"
import "CollidableInterfaceCompositeInterface"

public class CollidableCharacterBehavior : CollidableDestroyableDamageableBehavior
{
public:
   CollidableCharacterBehavior jinit_CollidableCharacterBehavior_1(bool collidable)
   {
      {
        jinit_CollidableDestroyableDamageableBehavior_1(collidable);
      }
      return this;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
      CollidableBaseBehavior jtemp1;
      PickupBehavior jtemp2;
        CollisionTypeFactory collisionTypeFactory;
        CollisionType collisionType;
        collisionTypeFactory = CollisionTypeFactory_getInstance();
        jtemp1 = collidableInterfaceCompositeInterface.getCollidableInferface();
        collisionType = jtemp1.getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
            CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
            collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(ownerLayer));
            jtemp2 = collidableDestroyableDamageableLayer.getPickupBehavior();
            jtemp2.doPickupLayer(((JObject)(collidableInterfaceCompositeInterface)));
        } else {
            CollidableDestroyableDamageableBehavior::collide(ownerLayer, collidableInterfaceCompositeInterface);
        }
   }
   virtual void collideInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
   }
};


void CollidableCharacterBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


