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
import "HighScoresHelperBaseInterface"
import "LogUtil"
import "LastFetchHighScoresFactory"
import "HighScores"
import "CommonStrings"
import "StringMaker"
import "NullHighScoresSingletonFactory"

public class HighScoresHelperBase : JObject
{
public:
   LogUtil logUtil;
   HighScores * highScoresArrayP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HighScoresHelperBaseInterface") || !strcmp(jname, "HighScoresResultsListener") || JObject::jimplements(jname);
   }

   void jfields_HighScoresHelperBase()
   {
      LastFetchHighScoresFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = LastFetchHighScoresFactory_getInstance();
    this.highScoresArrayP = jtemp1.highScoresArray;
   }

   HighScoresHelperBase jinit_HighScoresHelperBase_0()
   {
      jinit_JObject_0();
      jfields_HighScoresHelperBase();
      return this;
   }
   virtual void setHighScoresArray(HighScores * highScoresArrayP)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        if (highScoresArrayP != null) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(commonStrings.START);
            jtemp2 = jtemp3.appendint(JR_len(highScoresArrayP));
            this.logUtil.putF(jtemp2.toString(), this, JR_lit("setHighScoresArray"));
        } else {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, JR_lit("setHighScoresArray"));
        }
        this.highScoresArrayP = highScoresArrayP;
   }
   virtual HighScores getNextHighScores()
   {
        return NullHighScoresSingletonFactory_getInstance();
   }
   virtual bool isAnyHighScores()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setSelectedHighScores(HighScores selectedHighScores)
   {
   }
   virtual HighScores getSelectedHighScores()
   {
        return NullHighScoresSingletonFactory_getInstance();
   }
   virtual HighScores * getHighScoresArray()
   {
        return this.highScoresArrayP;
   }
   virtual void selectHighScores()
   {
   }
};


void HighScoresHelperBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


