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
// package org.allbinary.game.layer.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SpecialGameInputInterfaceProcessor"
import "SpecialGameInputInterface"
import "AllBinaryLayerManager"
import "GameKeyEvent"

public class Special5GameInputInterfaceProcessor : SpecialGameInputInterfaceProcessor
{
public:
   Special5GameInputInterfaceProcessor jinit_Special5GameInputInterfaceProcessor_1(JObject collidableDestroyableDamageableLayer)
   {
      {
        jinit_SpecialGameInputInterfaceProcessor_1(collidableDestroyableDamageableLayer);
      }
      return this;
   }
   virtual void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
   {
        ((void (*)(void *, void *, void *))JR_method(this.specialGameInputInterface, "special5"))(this.specialGameInputInterface, allbinaryLayerManager, gameKeyEvent);
   }
};


void Special5GameInputInterfaceProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


