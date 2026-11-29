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
      {
        
        
        
        
        
        jinit_Gauge_4(gameConfiguration.getName(), gameConfiguration.isModifiable().booleanValue(), gameConfiguration.getMaxValue().intValue() - gameConfiguration.getMinValue().intValue(), gameConfiguration.getValue().intValue() - gameConfiguration.getMinValue().intValue());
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


