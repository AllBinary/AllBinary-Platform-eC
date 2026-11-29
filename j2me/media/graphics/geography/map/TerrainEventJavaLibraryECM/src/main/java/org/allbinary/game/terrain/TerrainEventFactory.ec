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
// package org.allbinary.game.terrain
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObjectFactoryInterface"
import "TerrainEvent"
import "NullUtil"
import "AllBinaryEventObject"

public class TerrainEventFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryEventObjectFactoryInterface") || JObject::jimplements(jname);
   }
   TerrainEventFactory jinit_TerrainEventFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual AllBinaryEventObject getInstance()
   {
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        return (TerrainEvent { }).jinit_TerrainEvent_1(jtemp1.NULL_OBJECT);
   }
};


void TerrainEventFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


