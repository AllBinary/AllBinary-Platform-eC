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
import "RemoteHighScoresSubmissionProcessorInterface"
import "LogUtil"
import "CommonStrings"
import "NoCrypt"
import "GameInfoData"
import "ABHashtable"
import "HashtableUtil"
import "RemoteHighScoresData"
import "DisplayInfoSingleton"
import "BooleanFactory"
import "GameConfigurationCentral"
import "XmlRpcAbeClient"
import "XmlRpcRemoteHighScoresClient"
import "RemoteHighScores"
import "AbeClientInformationInterface"
import "HighScore"

public class RemoteHighScoresSubmissionProcessor : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   NoCrypt noCrypt;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RemoteHighScoresSubmissionProcessorInterface") || JObject::jimplements(jname);
   }

   void jfields_RemoteHighScoresSubmissionProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.noCrypt = (NoCrypt { }).jinit_NoCrypt_0();
   }
   RemoteHighScoresSubmissionProcessor jinit_RemoteHighScoresSubmissionProcessor_0()
   {
      jinit_JObject_0();
      jfields_RemoteHighScoresSubmissionProcessor();
      {
      }
      return this;
   }
   virtual void process(RemoteHighScores remoteHighScores, JObject abeClientInformation, HighScore highScore)
   {
      HashtableUtil jtemp1;
      GameInfo jtemp2;
      RemoteHighScoresData jtemp3;
      RemoteHighScoresData jtemp4;
      SoftwareInformation jtemp5;
      Boolean jtemp6;
      BooleanFactory jtemp7;
      RemoteHighScoresData jtemp8;
      GameConfigurationCentral jtemp9;
      RemoteHighScoresData jtemp10;
      XmlRpcRemoteHighScoresClient jtemp11;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameInfoData gameInfoData;
            ABHashtable hashtable;
            DisplayInfoSingleton displayInfoSingleton;
            this.logUtil.putF(JR_lit("Begin Remote HighScores Submission"), this, this.commonStrings.PROCESS);
            gameInfoData = GameInfoData_getInstance();
            hashtable = ((ABHashtable)((void * (*)(void *))JR_method(abeClientInformation, "toHashtable"))(abeClientInformation));
            jtemp2 = highScore.getGameInfo();
            jtemp1 = HashtableUtil_getInstance();
            jtemp1.putAll(jtemp2.toHashtable(), hashtable);
            jtemp3 = RemoteHighScoresData_getInstance();
            hashtable.put(jtemp3.CUSTOMER_USER_NAME, JR_lit("None"));
            jtemp4 = RemoteHighScoresData_getInstance();
            hashtable.put(jtemp4.DISPLAY_NAME, highScore.getName());
            jtemp5 = remoteHighScores.getSoftwareInformation();
            hashtable.put(gameInfoData.SOFTWARE_INFORMATION, jtemp5.toString());
            jtemp6 = remoteHighScores.getAscending();
            hashtable.put(remoteHighScores.ASCENDING, jtemp6.toString());
            displayInfoSingleton = DisplayInfoSingleton_getInstance();
            jtemp7 = BooleanFactory_getInstance();
            hashtable.put(displayInfoSingleton.ORIENTATION, jtemp7.toStringb(displayInfoSingleton.isPortrait()));
            jtemp8 = RemoteHighScoresData_getInstance();
            jtemp9 = GameConfigurationCentral_getInstance();
            hashtable.put(jtemp8.GAME_CONFIGURATION, jtemp9.toString());
            jtemp10 = RemoteHighScoresData_getInstance();
            hashtable.put(jtemp10.SCORE, JR_ofLong(highScore.getScore()));
            if ((XmlRpcAbeClient_jclinit(), XmlRpcAbeClient_isOnline)) {
                ABHashtable resultHashtable;
                jtemp11 = (XmlRpcRemoteHighScoresClient { }).jinit_XmlRpcRemoteHighScoresClient_3(abeClientInformation, JR_lit("highscoresubmissionservicessl.php"), JR_lit("HighScoreSubmissionService.process"));
                resultHashtable = ((ABHashtable)(jtemp11.get__2(hashtable, this.noCrypt)));
                remoteHighScores.update(resultHashtable);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void RemoteHighScoresSubmissionProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


