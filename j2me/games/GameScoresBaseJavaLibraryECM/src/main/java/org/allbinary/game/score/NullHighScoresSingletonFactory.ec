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

public class NullHighScoresSingletonFactory : JObject
{
public:

   NullHighScoresSingletonFactory jinit_NullHighScoresSingletonFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

HighScores NullHighScoresSingletonFactory_SINGLETON;

void NullHighScoresSingletonFactory_jclinit()
{
   static bool jdone = false;
      CommonStrings jtemp1;
      CommonStrings jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = CommonStrings_getInstance();
    jtemp2 = CommonStrings_getInstance();
    
   NullHighScoresSingletonFactory_SINGLETON = (HighScores { }).jinit_HighScores_3(jtemp1.LOADING, JR_lit("High Scores Not Loaded"), jtemp2.PERIODS);
}

HighScores NullHighScoresSingletonFactory_getInstance()
{
        return (NullHighScoresSingletonFactory_jclinit(), NullHighScoresSingletonFactory_SINGLETON);
}


