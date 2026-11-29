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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameRunnable"

public class NullWaitGameRunnable : GameRunnable
{
public:

   NullWaitGameRunnable jinit_NullWaitGameRunnable_0()
   {
      jinit_GameRunnable_0();
      return this;
   }
};

GameRunnable NullWaitGameRunnable_instance;

void NullWaitGameRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullWaitGameRunnable_instance = (NullWaitGameRunnable { }).jinit_NullWaitGameRunnable_0();
}

GameRunnable NullWaitGameRunnable_getInstance()
{
        return (NullWaitGameRunnable_jclinit(), NullWaitGameRunnable_instance);
}


