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
import "CollisionHelper"
import "AllBinaryLayer"
import "CollidableCompositeLayer"

public class SourceCollisionHelper : CollisionHelper
{
public:
   SourceCollisionHelper jinit_SourceCollisionHelper_1(AllBinaryLayer layerInterface)
   {
      {
        jinit_CollisionHelper_1(layerInterface);
      }
      return this;
   }
   virtual bool isCollidable(CollidableCompositeLayer layerInterface)
   {
        if (this.sourceLayerInterface != layerInterface) {
            return true;
        }
        return false;
   }
};


void SourceCollisionHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


