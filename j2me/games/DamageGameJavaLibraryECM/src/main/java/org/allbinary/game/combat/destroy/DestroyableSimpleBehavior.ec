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
// package org.allbinary.game.combat.destroy
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DestroyableBaseBehavior"
import "CollidableCompositeLayer"
import "DestroyedLayerProcessor"

public class DestroyableSimpleBehavior : DestroyableBaseBehavior
{
public:
   CollidableCompositeLayer ownerLayer;
   bool destroyed;

   void jfields_DestroyableSimpleBehavior()
   {
    this.destroyed = false;
   }
   DestroyableSimpleBehavior jinit_DestroyableSimpleBehavior_1(CollidableCompositeLayer ownerLayer)
   {
      jinit_DestroyableBaseBehavior_0();
      jfields_DestroyableSimpleBehavior();
      {
        this.ownerLayer = ownerLayer;
      }
      return this;
   }
   virtual bool isDestroyed()
   {
        return this.destroyed;
   }
   virtual void setDestroyed(bool destroyed)
   {
      BasicLayerProcessor jtemp1;
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            jtemp1 = DestroyedLayerProcessor_getInstance();
            jtemp1.add(this.ownerLayer);
        }
   }
};


void DestroyableSimpleBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


