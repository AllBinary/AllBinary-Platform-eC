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
// package org.allbinary.game.collision.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableInterfaceCompositeInterface"
import "LayerManager"
import "CollidableBaseBehavior"
import "CollidableCompositeLayer"

public class AllBinaryCollisionManager : JObject
{
public:
   AllBinaryCollisionManager jinit_AllBinaryCollisionManager_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void process(LayerManager layerManager, JObject collidableInterfaceCompositeInterface, int startIndex)
   {
        int size;
        size = layerManager.getSize();
        { int index; for (index = startIndex + 1; index < size; index++) {
            JObject collidableInterfaceCompositeInterface2;
            collidableInterfaceCompositeInterface2 = ((JObject)(layerManager.getLayerAt(index)));
            this.collide(layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2);
        } }
   }
   void collide(LayerManager layerManager, JObject collidableInterfaceCompositeInterface, JObject collidableInterfaceCompositeInterface2)
   {
        CollidableBaseBehavior collidableBase2;
        CollidableBaseBehavior collidableBase;
        collidableBase2 = ((CollidableBaseBehavior)((void * (*)(void *))JR_method(collidableInterfaceCompositeInterface2, "getCollidableInferface"))(collidableInterfaceCompositeInterface2));
        collidableBase = ((CollidableBaseBehavior)((void * (*)(void *))JR_method(collidableInterfaceCompositeInterface, "getCollidableInferface"))(collidableInterfaceCompositeInterface));
        if (collidableBase2.isCollidable(((CollidableCompositeLayer)(collidableInterfaceCompositeInterface)))) {
            if (collidableBase.isCollisionInterface(((CollidableCompositeLayer)(collidableInterfaceCompositeInterface)), collidableInterfaceCompositeInterface2)) {
                collidableBase.collideInterface(((CollidableCompositeLayer)(collidableInterfaceCompositeInterface)), collidableInterfaceCompositeInterface2);
                collidableBase2.collideInterface(((CollidableCompositeLayer)(collidableInterfaceCompositeInterface)), collidableInterfaceCompositeInterface);
            }
        }
   }
};

AllBinaryCollisionManager AllBinaryCollisionManager_allBinaryCollisionManager;

void AllBinaryCollisionManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryCollisionManager_allBinaryCollisionManager = (AllBinaryCollisionManager { }).jinit_AllBinaryCollisionManager_0();
}

AllBinaryCollisionManager AllBinaryCollisionManager_getInstance()
{
        return (AllBinaryCollisionManager_jclinit(), AllBinaryCollisionManager_allBinaryCollisionManager);
}


