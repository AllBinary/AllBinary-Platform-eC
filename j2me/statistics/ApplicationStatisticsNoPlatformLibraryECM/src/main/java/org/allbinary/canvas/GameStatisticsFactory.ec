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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseGameStatistics"

//NoPlatform
public class GameStatisticsFactory : BaseGameStatistics
{
public:

   GameStatisticsFactory jinit_GameStatisticsFactory_0()
   {
      jinit_BaseGameStatistics_0();
      return this;
   }
   virtual void add(JString string)
   {
   }
   virtual JString toString()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

GameStatisticsFactory GameStatisticsFactory_instance;

void GameStatisticsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameStatisticsFactory_instance = (GameStatisticsFactory { }).jinit_GameStatisticsFactory_0();
}

GameStatisticsFactory GameStatisticsFactory_getInstance()
{
        return (GameStatisticsFactory_jclinit(), GameStatisticsFactory_instance);
}


