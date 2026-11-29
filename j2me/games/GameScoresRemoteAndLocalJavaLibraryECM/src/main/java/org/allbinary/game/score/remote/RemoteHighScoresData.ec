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
// package org.allbinary.game.score.remote
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class RemoteHighScoresData : JObject
{
public:
   JString HIGH_SCORES;
   JString CUSTOMER_USER_NAME;
   JString DISPLAY_NAME;
   JString SCORE;
   JString GAME_INFO;
   JString GAME_CONFIGURATION;

   void jfields_RemoteHighScoresData()
   {
    this.HIGH_SCORES = JR_lit("HIGH_SCORES");
    this.CUSTOMER_USER_NAME = JR_lit("CUSTOMER_USER_NAME");
    this.DISPLAY_NAME = JR_lit("DISPLAY_NAME");
    this.SCORE = JR_lit("SCORE");
    this.GAME_INFO = JR_lit("GAME_INFO");
    this.GAME_CONFIGURATION = JR_lit("GAME_CONFIGURATION");
   }

   RemoteHighScoresData jinit_RemoteHighScoresData_0()
   {
      jinit_JObject_0();
      jfields_RemoteHighScoresData();
      return this;
   }
};

RemoteHighScoresData RemoteHighScoresData_SINGLETON;

void RemoteHighScoresData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RemoteHighScoresData_SINGLETON = (RemoteHighScoresData { }).jinit_RemoteHighScoresData_0();
}

RemoteHighScoresData RemoteHighScoresData_getInstance()
{
        return (RemoteHighScoresData_jclinit(), RemoteHighScoresData_SINGLETON);
}


