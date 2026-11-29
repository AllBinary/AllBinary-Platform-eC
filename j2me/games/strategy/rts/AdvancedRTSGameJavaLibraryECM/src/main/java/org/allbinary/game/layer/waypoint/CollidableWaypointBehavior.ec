/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableRTSBehavior"
import "CollidableCompositeLayer"
import "CollidableInterfaceCompositeInterface"

public class CollidableWaypointBehavior : CollidableRTSBehavior
{
public:
   CollidableWaypointBehavior jinit_CollidableWaypointBehavior_1(bool collidable)
   {
      {
        jinit_CollidableRTSBehavior_1(collidable);
      }
      return this;
   }
   virtual bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
   {
        return false;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
   {
   }
   virtual bool isCollisionInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterface)
   {
        return false;
   }
   virtual void collideInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterface)
   {
   }
};


void CollidableWaypointBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


