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
import "CollisionProcessor"
import "Features"
import "GameFeatureFactory"
import "OpenGLFeatureUtil"
import "Collision2DProcessor"
import "CollisionThreedProcessor"
import "AllBinaryLayer"

public class LayerCollisionUtil : JObject
{
public:
   CollisionProcessor collisionProcessor;
   LayerCollisionUtil jinit_LayerCollisionUtil_0()
   {
      OpenGLFeatureUtil jtemp1;
      jinit_JObject_0();
      {
        Features features;
        GameFeatureFactory gameFeatureFactory;
        features = Features_getInstance();
        gameFeatureFactory = GameFeatureFactory_getInstance();
        jtemp1 = OpenGLFeatureUtil_getInstance();
        if (jtemp1.isAnyThreed() && !features.isFeature(gameFeatureFactory.COLLISIONS_FORCED_TWO_DIMENSIONAL)) {
            this.collisionProcessor = (CollisionThreedProcessor { }).jinit_CollisionThreedProcessor_0();
        } else {
            this.collisionProcessor = (Collision2DProcessor { }).jinit_Collision2DProcessor_0();
        }
      }
      return this;
   }
   virtual bool isCollision(AllBinaryLayer myLayer, AllBinaryLayer myLayer2)
   {
        return this.collisionProcessor.isCollision(myLayer, myLayer2);
   }
};

LayerCollisionUtil LayerCollisionUtil_instance;

void LayerCollisionUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerCollisionUtil_instance = (LayerCollisionUtil { }).jinit_LayerCollisionUtil_0();
}

LayerCollisionUtil LayerCollisionUtil_getInstance()
{
        return (LayerCollisionUtil_jclinit(), LayerCollisionUtil_instance);
}


