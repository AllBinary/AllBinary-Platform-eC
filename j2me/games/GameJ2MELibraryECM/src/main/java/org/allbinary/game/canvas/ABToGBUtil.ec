/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullCanvas"
import "Canvas"
import "AllBinaryGameLayerManager"

public class ABToGBUtil : JObject
{
public:
   Canvas abCanvas;
   AllBinaryGameLayerManager allBinaryGameLayerManager;

   void jfields_ABToGBUtil()
   {
    this.abCanvas = (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS);
    this.allBinaryGameLayerManager = AllBinaryGameLayerManager_getNullInstance();
   }

   ABToGBUtil jinit_ABToGBUtil_0()
   {
      jinit_JObject_0();
      jfields_ABToGBUtil();
      return this;
   }
};

ABToGBUtil ABToGBUtil_instance;

void ABToGBUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ABToGBUtil_instance = (ABToGBUtil { }).jinit_ABToGBUtil_0();
}

ABToGBUtil ABToGBUtil_getInstance()
{
        return (ABToGBUtil_jclinit(), ABToGBUtil_instance);
}


