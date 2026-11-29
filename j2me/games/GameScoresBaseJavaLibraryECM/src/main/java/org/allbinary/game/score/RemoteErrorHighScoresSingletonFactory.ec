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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HighScores"
import "CommonStrings"

public class RemoteErrorHighScoresSingletonFactory : JObject
{
public:

   RemoteErrorHighScoresSingletonFactory jinit_RemoteErrorHighScoresSingletonFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

HighScores RemoteErrorHighScoresSingletonFactory_SINGLETON;

void RemoteErrorHighScoresSingletonFactory_jclinit()
{
   static bool jdone = false;
      CommonStrings jtemp1;
      CommonStrings jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = CommonStrings_getInstance();
    jtemp2 = CommonStrings_getInstance();
    
   RemoteErrorHighScoresSingletonFactory_SINGLETON = (HighScores { }).jinit_HighScores_3(jtemp1.LOADING, JR_lit("Remote High Scores Did Not Load"), jtemp2.PERIODS);
}

HighScores RemoteErrorHighScoresSingletonFactory_getInstance()
{
        return (RemoteErrorHighScoresSingletonFactory_jclinit(), RemoteErrorHighScoresSingletonFactory_SINGLETON);
}


