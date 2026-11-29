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
import "AbeClientInformationInterface"
import "SoftwareInformation"
import "HighScores"
import "GameInfo"
import "HighScoresResultsListener"
import "SecondaryThreadPool"
import "ARunnable"
import "RecordStoreHighScores"
import "ScoreComparator"
import "GameType"
import "GameTypeFactory"
import "BasicHighScoresGameInfoFactory"
import "RemoteHighScores"
import "BooleanFactory"
import "LastFetchHighScoresFactory"
import "HighScoresHelper2"
import "HighScoresHelperBaseInterface"

public class BasicHighScoresFactory : HighScoresBase
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   SoftwareInformation softwareInformation;
   HighScores * highScoresArray;
   JString TOP;
   JString SCORES;
   JString PERSONAL_HIGH_SCORES;
   JString WORLD_TOP_SCORES;
   JString FETCH;

   void jfields_BasicHighScoresFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.highScoresArray = ((HighScores *) JR_newArray(sizeof(HighScores), 2));
    this.TOP = JR_lit("Top");
    this.SCORES = JR_lit("Scores");
    this.PERSONAL_HIGH_SCORES = JR_lit("Personal Top Scores");
    this.WORLD_TOP_SCORES = JR_lit("World Top Scores");
    this.FETCH = JR_lit("fetchHighScores");
   }
   BasicHighScoresFactory jinit_BasicHighScoresFactory_2(JObject abeClientInformation, SoftwareInformation softwareInformation)
   {
      jinit_HighScoresBase_0();
      jfields_BasicHighScoresFactory();
      {
        this.abeClientInformation = abeClientInformation;
        this.softwareInformation = softwareInformation;
      }
      return this;
   }
   virtual void fetchHighScores(GameInfo gameInfo, JObject highScoresResultsListener)
   {
        this.logUtil.putF(JR_lit("Getting Remote/Local HighScores"), this, this.FETCH);
        this.fetchHighScoresPreload(gameInfo, highScoresResultsListener, true);
   }
   virtual void fetchHighScoresPreload(GameInfo gameInfo, JObject highScoresResultsListener, bool preload)
   {
      ThreadPool jtemp1;
        jtemp1 = SecondaryThreadPool_getInstance();
        jtemp1.runTask(null /* Java anonymous class of ARunnable: not converted */);
   }
   virtual JObject createHighScoresHelper()
   {
        return (HighScoresHelper2 { }).jinit_HighScoresHelper2_0();
   }
};


void BasicHighScoresFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

bool BasicHighScoresFactory_loaded(int index2)
{
        if (index2 >= 0) {
            return true;
        }
        return false;
}


