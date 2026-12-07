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
import "GameConfigurationCentral"
import "GameConfiguration"

public class GameSpeed : JObject
{
public:

   GameSpeed jinit_GameSpeed_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int getSpeed()
   {
      GameConfigurationCentral jtemp1;
      Integer jtemp2;
      Integer jtemp3;
        GameConfiguration speedGameConfiguration;
        jtemp1 = GameConfigurationCentral_getInstance();
        speedGameConfiguration = jtemp1.SPEED;
        jtemp2 = speedGameConfiguration.getMaxValue();
        jtemp3 = speedGameConfiguration.getValue();
        return (jtemp2.intValue() - jtemp3.intValue() + 1);
   }
   virtual int getDelay()
   {
      GameConfigurationCentral jtemp4;
      Integer jtemp5;
      Integer jtemp6;
        GameConfiguration speedGameConfiguration;
        jtemp4 = GameConfigurationCentral_getInstance();
        speedGameConfiguration = jtemp4.SPEED;
        jtemp5 = speedGameConfiguration.getMaxValue();
        jtemp6 = speedGameConfiguration.getValue();
        return 19 * (jtemp5.intValue() - jtemp6.intValue());
   }
};

GameSpeed GameSpeed_instance;

void GameSpeed_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameSpeed_instance = (GameSpeed { }).jinit_GameSpeed_0();
}

GameSpeed GameSpeed_getInstance()
{
        return (GameSpeed_jclinit(), GameSpeed_instance);
}


