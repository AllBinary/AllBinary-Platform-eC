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
// package org.allbinary.game.tick
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TickableInterface"
import "AllBinaryLayerManager"

public class NullTickable : JObject
{
public:
   JString NAME;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TickableInterface") || !strcmp(jname, "NamedInterface") || JObject::jimplements(jname);
   }

   void jfields_NullTickable()
   {
    this.NAME = JR_lit("NulLTickable");
   }

   NullTickable jinit_NullTickable_0()
   {
      jinit_JObject_0();
      jfields_NullTickable();
      return this;
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
   }
   virtual JString getName()
   {
        return this.NAME;
   }
};

NullTickable NullTickable_SINGLETON;

void NullTickable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullTickable_SINGLETON = (NullTickable { }).jinit_NullTickable_0();
}

NullTickable NullTickable_getInstance()
{
        return (NullTickable_jclinit(), NullTickable_SINGLETON);
}


