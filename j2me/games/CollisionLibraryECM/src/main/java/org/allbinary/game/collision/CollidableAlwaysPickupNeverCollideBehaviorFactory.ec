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
import "CollidableAlwaysPickupNeverCollideBehavior"
import "CollidableBaseBehavior"

public class CollidableAlwaysPickupNeverCollideBehaviorFactory : CollidableBaseBehaviorFactory
{
public:
   CollidableAlwaysPickupNeverCollideBehavior instance;

   void jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory()
   {
    this.instance = (CollidableAlwaysPickupNeverCollideBehavior { }).jinit_CollidableAlwaysPickupNeverCollideBehavior_0();
   }

   CollidableAlwaysPickupNeverCollideBehaviorFactory jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0()
   {
      jinit_CollidableBaseBehaviorFactory_0();
      jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory();
      return this;
   }
   virtual CollidableBaseBehavior createBehavior()
   {
        return this.instance;
   }
};

CollidableAlwaysPickupNeverCollideBehaviorFactory CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC;

void CollidableAlwaysPickupNeverCollideBehaviorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC = (CollidableAlwaysPickupNeverCollideBehaviorFactory { }).jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0();
}

CollidableAlwaysPickupNeverCollideBehaviorFactory CollidableAlwaysPickupNeverCollideBehaviorFactory_getInstance()
{
        return (CollidableAlwaysPickupNeverCollideBehaviorFactory_jclinit(), CollidableAlwaysPickupNeverCollideBehaviorFactory_instanceC);
}


