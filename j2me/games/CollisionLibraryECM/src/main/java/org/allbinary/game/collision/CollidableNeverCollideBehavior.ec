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
import "CollidableBaseBehavior"
import "CollidableCompositeLayer"
import "CollidableInterfaceCompositeInterface"

public class CollidableNeverCollideBehavior : CollidableBaseBehavior
{
public:
   CollidableNeverCollideBehavior jinit_CollidableNeverCollideBehavior_1(bool isCollidable)
   {
      {
        jinit_CollidableBaseBehavior_1(isCollidable);
      }
      return this;
   }
   virtual bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer allbinaryCollidableLayer)
   {
        return false;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer allbinaryCollidableLayer)
   {
   }
   virtual void collideInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
   }
   virtual bool isCollisionInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        return false;
   }
};


void CollidableNeverCollideBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


