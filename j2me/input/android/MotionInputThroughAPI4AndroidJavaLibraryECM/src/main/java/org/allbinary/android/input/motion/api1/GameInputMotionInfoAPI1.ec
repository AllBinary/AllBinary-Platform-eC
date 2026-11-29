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
// package org.allbinary.android.input.motion.api1
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameInputMotionInfo"

public class GameInputMotionInfoAPI1 : GameInputMotionInfo
{
public:
   GameInputMotionInfoAPI1 jinit_GameInputMotionInfoAPI1_0()
   {
      {
        jinit_GameInputMotionInfo_2(4, 1);
      }
      return this;
   }
};

GameInputMotionInfoAPI1 GameInputMotionInfoAPI1_instance;

void GameInputMotionInfoAPI1_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameInputMotionInfoAPI1_instance = (GameInputMotionInfoAPI1 { }).jinit_GameInputMotionInfoAPI1_0();
}

GameInputMotionInfoAPI1 GameInputMotionInfoAPI1_getInstance()
{
        return (GameInputMotionInfoAPI1_jclinit(), GameInputMotionInfoAPI1_instance);
}


