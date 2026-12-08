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
import "HighScoresBase"
import "LogUtil"
import "HighScores"
import "GameInfo"
import "HighScoresResultsListener"
import "HighScoresHelperBase"
import "HighScoresHelperBaseInterface"

public class NoHighScoresFactory : HighScoresBase
{
public:
   LogUtil logUtil;
   HighScores * NO_HIGH_SCORES;

   void jfields_NoHighScoresFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.NO_HIGH_SCORES = ((HighScores *) JR_newArray(sizeof(HighScores), 0));
   }
   NoHighScoresFactory jinit_NoHighScoresFactory_0()
   {
      jinit_HighScoresBase_0();
      jfields_NoHighScoresFactory();
      {
      }
      return this;
   }
   virtual void fetchHighScores(GameInfo gameInfo, JObject highScoresResultsListener)
   {
        this.logUtil.putF(JR_lit("Getting No HighScores"), this, JR_lit("fetchHighScores"));
        ((void (*)(void *, void *))JR_method(highScoresResultsListener, "setHighScoresArray"))(highScoresResultsListener, (void *)(this.NO_HIGH_SCORES));
   }
   virtual JObject createHighScoresHelper()
   {
        return (HighScoresHelperBase { }).jinit_HighScoresHelperBase_0();
   }
};

NoHighScoresFactory NoHighScoresFactory_instance;

void NoHighScoresFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoHighScoresFactory_instance = (NoHighScoresFactory { }).jinit_NoHighScoresFactory_0();
}

NoHighScoresFactory NoHighScoresFactory_getInstance()
{
        return (NoHighScoresFactory_jclinit(), NoHighScoresFactory_instance);
}


