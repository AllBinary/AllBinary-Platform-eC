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
import "CollisionType"

public class CollisionTypeFactory : JObject
{
public:
   CollisionType NONE;
   CollisionType DAMAGE;
   CollisionType PICKUP;
   CollisionType COLLISION;

   void jfields_CollisionTypeFactory()
   {
    this.NONE = (CollisionType { }).jinit_CollisionType_1(JR_lit("None"));
    this.DAMAGE = (CollisionType { }).jinit_CollisionType_1(JR_lit("Damage"));
    this.PICKUP = (CollisionType { }).jinit_CollisionType_1(JR_lit("Pickup"));
    this.COLLISION = (CollisionType { }).jinit_CollisionType_1(JR_lit("Collision"));
   }

   CollisionTypeFactory jinit_CollisionTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_CollisionTypeFactory();
      return this;
   }
};

CollisionTypeFactory CollisionTypeFactory_SINGLETON;

void CollisionTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CollisionTypeFactory_SINGLETON = (CollisionTypeFactory { }).jinit_CollisionTypeFactory_0();
}

CollisionTypeFactory CollisionTypeFactory_getInstance()
{
        return (CollisionTypeFactory_jclinit(), CollisionTypeFactory_SINGLETON);
}


