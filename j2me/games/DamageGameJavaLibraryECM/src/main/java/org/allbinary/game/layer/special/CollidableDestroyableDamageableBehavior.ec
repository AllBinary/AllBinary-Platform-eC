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
import "CollidableBaseBehavior"
import "DamageUtil"
import "CollidableCompositeLayer"
import "CollidableDestroyableDamageableLayer"
import "ForcedLogUtil"
import "CollidableInterfaceCompositeInterface"

public class CollidableDestroyableDamageableBehavior : CollidableBaseBehavior
{
public:
   DamageUtil damageUtil;

   void jfields_CollidableDestroyableDamageableBehavior()
   {
    this.damageUtil = DamageUtil_getInstance();
   }
   CollidableDestroyableDamageableBehavior jinit_CollidableDestroyableDamageableBehavior_1(bool collidable)
   {
      {
        jinit_CollidableBaseBehavior_1(collidable);
        jfields_CollidableDestroyableDamageableBehavior();
      }
      return this;
   }
   virtual bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
   {
        if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]) {
            return CollidableBaseBehavior::isCollision(ownerLayer, collisionLayer);
        }
        return false;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
        CollidableDestroyableDamageableLayer ownerCollidableDestroyableDamageableLayer;
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
        ownerCollidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(ownerLayer));
        collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(collidableInterfaceCompositeInterface));
        ownerCollidableDestroyableDamageableLayer.damage(collidableDestroyableDamageableLayer.getDamage(0), 0);
   }
   virtual bool isCollisionInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        ForcedLogUtil_log(JR_lit("No Longer Used"), this);
        return false;
   }
   virtual void collideInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        ForcedLogUtil_log(JR_lit("No Longer Used"), this);
   }
};


void CollidableDestroyableDamageableBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


