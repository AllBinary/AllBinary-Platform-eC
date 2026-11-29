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
import "Features"
import "GameFeatureFactory"
import "SourceCollisionHelper"
import "AllBinaryLayer"
import "CollisionHelper"

public class CollidableHelperFactory : JObject
{
public:

   CollidableHelperFactory jinit_CollidableHelperFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void CollidableHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

CollisionHelper CollidableHelperFactory_getInstance()
{
      Features jtemp1;
      GameFeatureFactory jtemp2;
        jtemp2 = GameFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isFeature(jtemp2.COLLISIONS_WITH_SOURCE)) {
            return (CollisionHelper { }).jinit_CollisionHelper_1((AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER));
        } else {
            return (SourceCollisionHelper { }).jinit_SourceCollisionHelper_1((AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER));
        }
}


