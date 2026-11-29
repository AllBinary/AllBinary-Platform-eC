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
// package org.allbinary.game.collision
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableNeverCollideBehavior"
import "CollisionTypeFactory"
import "CollisionType"
import "AllBinaryLayer"

public class CollidableAlwaysPickupNeverCollideBehavior : CollidableNeverCollideBehavior
{
public:
   CollidableAlwaysPickupNeverCollideBehavior jinit_CollidableAlwaysPickupNeverCollideBehavior_0()
   {
      {
        jinit_CollidableNeverCollideBehavior_1(true);
      }
      return this;
   }
   virtual CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
   {
      CollisionTypeFactory jtemp1;
        jtemp1 = CollisionTypeFactory_getInstance();
        return jtemp1.PICKUP;
   }
};


void CollidableAlwaysPickupNeverCollideBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


