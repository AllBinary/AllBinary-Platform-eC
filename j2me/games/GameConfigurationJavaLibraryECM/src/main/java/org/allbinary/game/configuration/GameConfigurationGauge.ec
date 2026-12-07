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
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Gauge"
import "GameConfiguration"

public class GameConfigurationGauge : Gauge
{
public:
   GameConfigurationGauge jinit_GameConfigurationGauge_1(GameConfiguration gameConfiguration)
   {
      Boolean jtemp1;
      Integer jtemp2;
      Integer jtemp3;
      Integer jtemp4;
      Integer jtemp5;
      {
        jtemp2 = gameConfiguration.getMaxValue();
        jtemp3 = gameConfiguration.getMinValue();
        jtemp4 = gameConfiguration.getValue();
        jtemp5 = gameConfiguration.getMinValue();
        jtemp1 = gameConfiguration.isModifiable();
        jinit_Gauge_4(gameConfiguration.getName(), jtemp1.booleanValue(), jtemp2.intValue() - jtemp3.intValue(), jtemp4.intValue() - jtemp5.intValue());
      }
      return this;
   }
};


void GameConfigurationGauge_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


