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
// package org.allbinary.android.input.motion.api5
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameInputMotionInfo"

public class GameInputMotionInfoAPI5 : GameInputMotionInfo
{
public:
   GameInputMotionInfoAPI5 jinit_GameInputMotionInfoAPI5_0()
   {
      {
        jinit_GameInputMotionInfo_2((Integer_jclinit(), Integer_MAX_VALUE), 10);
      }
      return this;
   }
};

GameInputMotionInfoAPI5 GameInputMotionInfoAPI5_instance;

void GameInputMotionInfoAPI5_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameInputMotionInfoAPI5_instance = (GameInputMotionInfoAPI5 { }).jinit_GameInputMotionInfoAPI5_0();
}

GameInputMotionInfoAPI5 GameInputMotionInfoAPI5_getInstance()
{
        return (GameInputMotionInfoAPI5_jclinit(), GameInputMotionInfoAPI5_instance);
}


