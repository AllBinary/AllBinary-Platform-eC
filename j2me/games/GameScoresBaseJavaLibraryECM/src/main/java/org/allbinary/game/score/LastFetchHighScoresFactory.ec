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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "NoHighScoresFactory"
import "HighScores"

public class LastFetchHighScoresFactory : JObject
{
public:
   HighScores * highScoresArray;

   void jfields_LastFetchHighScoresFactory()
   {
      NoHighScoresFactory jtemp3;
    jtemp3 = NoHighScoresFactory_getInstance();
    this.highScoresArray = jtemp3.NO_HIGH_SCORES;
   }

   LastFetchHighScoresFactory jinit_LastFetchHighScoresFactory_0()
   {
      jinit_JObject_0();
      jfields_LastFetchHighScoresFactory();
      return this;
   }
};

JObject LastFetchHighScoresFactory_instance;

void LastFetchHighScoresFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   LastFetchHighScoresFactory_instance = jtemp1.NULL_OBJECT;
}

LastFetchHighScoresFactory LastFetchHighScoresFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((LastFetchHighScoresFactory_jclinit(), LastFetchHighScoresFactory_instance) == jtemp2.NULL_OBJECT) {
            LastFetchHighScoresFactory_instance = (LastFetchHighScoresFactory { }).jinit_LastFetchHighScoresFactory_0();
        }
        return ((LastFetchHighScoresFactory)((LastFetchHighScoresFactory_jclinit(), LastFetchHighScoresFactory_instance)));
}


