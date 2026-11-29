/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GameInputMotionInfo : JObject
{
public:
   int MAX_API;
   int MAX_POINTERS;
   GameInputMotionInfo jinit_GameInputMotionInfo_2(int maxApi, int maxPointers)
   {
      jinit_JObject_0();
      {
        this.MAX_API = maxApi;
        this.MAX_POINTERS = maxPointers;
      }
      return this;
   }
};


void GameInputMotionInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


