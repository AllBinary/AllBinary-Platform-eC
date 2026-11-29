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
// package org.allbinary.game.combat.destroy.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObjectFactoryInterface"
import "AllBinaryGameCanvas"
import "DestroyedEvent"
import "AllBinaryEventObject"

public class DestroyEventFactory : JObject
{
public:
   AllBinaryGameCanvas combatGameCanvas;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryEventObjectFactoryInterface") || JObject::jimplements(jname);
   }
   DestroyEventFactory jinit_DestroyEventFactory_1(AllBinaryGameCanvas combatGameCanvas)
   {
      jinit_JObject_0();
      {
        this.combatGameCanvas = combatGameCanvas;
      }
      return this;
   }
   virtual AllBinaryEventObject getInstance()
   {
        return (DestroyedEvent { }).jinit_DestroyedEvent_1(this.combatGameCanvas);
   }
};


void DestroyEventFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


