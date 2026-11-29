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
import "HighScoresFactoryInterface"
import "CommonStrings"
import "GameInfo"
import "HighScoresResultsListener"
import "HighScoresHelperBaseInterface"

public class HighScoresBase : JObject
{
public:
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HighScoresFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_HighScoresBase()
   {
    this.commonStrings = CommonStrings_getInstance();
   }
   HighScoresBase jinit_HighScoresBase_0()
   {
      jinit_JObject_0();
      jfields_HighScoresBase();
      {
      }
      return this;
   }
   virtual void fetchHighScores(GameInfo gameInfo, JObject highScoresResultsListener)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void fetchHighScoresPreload(GameInfo gameInfo, JObject highScoresResultsListener, bool preload)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject createHighScoresHelper()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void HighScoresBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


