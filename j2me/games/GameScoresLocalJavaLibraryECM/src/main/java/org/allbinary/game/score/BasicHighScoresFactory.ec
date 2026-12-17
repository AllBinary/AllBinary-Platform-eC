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
import "RecordStoreHighScores"
import "ScoreComparator"
import "HighScoresHelper2"
import "HighScoresHelperBaseInterface"

public class BasicHighScoresFactory : HighScoresBase
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   HighScores * highScoresArray;
   JString TOP;
   JString SCORES;
   JString PERSONAL_HIGH_SCORES;
   JString FETCH;

   void jfields_BasicHighScoresFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.highScoresArray = ((HighScores *) JR_newArray(sizeof(HighScores), 1));
    this.TOP = JR_lit("Top");
    this.SCORES = JR_lit("Scores");
    this.PERSONAL_HIGH_SCORES = JR_lit("Personal Top Scores");
    this.FETCH = JR_lit("fetchHighScores");
   }
   BasicHighScoresFactory jinit_BasicHighScoresFactory_2(JObject abeClientInformation, SoftwareInformation softwareInformation)
   {
      jinit_HighScoresBase_0();
      jfields_BasicHighScoresFactory();
      {
        this.abeClientInformation = abeClientInformation;
      }
      return this;
   }
   virtual void fetchHighScores(GameInfo gameInfo, JObject highScoresResultsListener)
   {
        this.logUtil.putF(JR_lit("Getting Local HighScores"), this, this.FETCH);
        this.fetchHighScoresPreload(gameInfo, highScoresResultsListener, true);
   }
   virtual void fetchHighScoresPreload(GameInfo gameInfo, JObject highScoresResultsListener, bool preload)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.highScoresArray[JR_index((void *)(this.highScoresArray), 0)] = RecordStoreHighScores_getInstance6(this.abeClientInformation, gameInfo, this.TOP, this.PERSONAL_HIGH_SCORES, this.SCORES, (ScoreComparator { }).jinit_ScoreComparator_1(true));
            ((void (*)(void *, void *))JR_method(highScoresResultsListener, "setHighScoresArray"))(highScoresResultsListener, (void *)(this.highScoresArray));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.FETCH, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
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


