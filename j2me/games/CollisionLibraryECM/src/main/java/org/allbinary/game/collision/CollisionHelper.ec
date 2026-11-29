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
import "AllBinaryLayer"
import "CollidableCompositeLayer"

public class CollisionHelper : JObject
{
public:
   AllBinaryLayer sourceLayerInterface;
   CollisionHelper jinit_CollisionHelper_1(AllBinaryLayer sourceLayerInterface)
   {
      jinit_JObject_0();
      {
        this.sourceLayerInterface = sourceLayerInterface;
      }
      return this;
   }
   virtual bool isCollidable(CollidableCompositeLayer layerInterface)
   {
        return true;
   }
   virtual AllBinaryLayer getOwnerLayerInterface()
   {
        return this.sourceLayerInterface;
   }
   virtual void setOwnerLayerInterface(AllBinaryLayer sourceLayerInterface)
   {
        this.sourceLayerInterface = sourceLayerInterface;
   }
};


void CollisionHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


