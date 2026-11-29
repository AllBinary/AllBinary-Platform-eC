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
// package org.allbinary.media.graphics.geography.map.drop
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DropCellPositionGeneratorInterface"
import "AllBinaryGameLayerManager"
import "BasicGeographicMap"
import "GeographicMapCellPosition"
import "AllBinaryLayerManager"

public class BaseDropCellPositionGenerator : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DropCellPositionGeneratorInterface") || JObject::jimplements(jname);
   }

   BaseDropCellPositionGenerator jinit_BaseDropCellPositionGenerator_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString getName()
   {
        
        return JR_getClass(this).getName();
   }
   virtual void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
   {
   }
   virtual bool isDropAllowedAt(GeographicMapCellPosition geographicMapCellPosition)
   {
        return true;
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
   }
};


void BaseDropCellPositionGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


