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
import "CollidableBaseBehaviorFactory"
import "CollidableNeverCollideBehavior"
import "CollidableBaseBehavior"

public class CollidableNeverCollideBehaviorFactory : CollidableBaseBehaviorFactory
{
public:
   CollidableNeverCollideBehavior instance;

   void jfields_CollidableNeverCollideBehaviorFactory()
   {
    this.instance = (CollidableNeverCollideBehavior { }).jinit_CollidableNeverCollideBehavior_1(false);
   }

   CollidableNeverCollideBehaviorFactory jinit_CollidableNeverCollideBehaviorFactory_0()
   {
      jinit_CollidableBaseBehaviorFactory_0();
      jfields_CollidableNeverCollideBehaviorFactory();
      return this;
   }
   virtual CollidableBaseBehavior createBehavior()
   {
        return this.instance;
   }
};

CollidableNeverCollideBehaviorFactory CollidableNeverCollideBehaviorFactory_instanceC;

void CollidableNeverCollideBehaviorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CollidableNeverCollideBehaviorFactory_instanceC = (CollidableNeverCollideBehaviorFactory { }).jinit_CollidableNeverCollideBehaviorFactory_0();
}

CollidableNeverCollideBehaviorFactory CollidableNeverCollideBehaviorFactory_getInstance()
{
        return (CollidableNeverCollideBehaviorFactory_jclinit(), CollidableNeverCollideBehaviorFactory_instanceC);
}


