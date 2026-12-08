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
import "RemoteHighScoresProcessorInterface"
import "LogUtil"
import "CommonStrings"
import "NoCrypt"
import "GameInfoData"
import "ABHashtable"
import "HashtableUtil"
import "DisplayInfoSingleton"
import "BooleanFactory"
import "RemoteHighScoresData"
import "GameConfigurationCentral"
import "XmlRpcAbeClient"
import "XmlRpcRemoteHighScoresClient"
import "RemoteHighScores"
import "AbeClientInformationInterface"
import "GameInfo"

public class RemoteHighScoresProcessor : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   NoCrypt noCrypt;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RemoteHighScoresProcessorInterface") || JObject::jimplements(jname);
   }

   void jfields_RemoteHighScoresProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.noCrypt = (NoCrypt { }).jinit_NoCrypt_0();
   }
   RemoteHighScoresProcessor jinit_RemoteHighScoresProcessor_0()
   {
      jinit_JObject_0();
      jfields_RemoteHighScoresProcessor();
      {
      }
      return this;
   }
   virtual void process(RemoteHighScores remoteHighScores, JObject abeClientInformation, GameInfo gameInfo)
   {
      HashtableUtil jtemp1;
      SoftwareInformation jtemp2;
      Boolean jtemp3;
      BooleanFactory jtemp4;
      RemoteHighScoresData jtemp5;
      GameConfigurationCentral jtemp6;
      XmlRpcRemoteHighScoresClient jtemp7;
        GameInfoData gameInfoData;
        ABHashtable hashtable;
        DisplayInfoSingleton displayInfoSingleton;
        this.logUtil.putF(JR_lit("Begin Remote HighScores Retrieval"), this, this.commonStrings.PROCESS);
        gameInfoData = GameInfoData_getInstance();
        hashtable = ((ABHashtable)((void * (*)(void *))JR_method(abeClientInformation, "toHashtable"))(abeClientInformation));
        jtemp1 = HashtableUtil_getInstance();
        jtemp1.putAll(gameInfo.toHashtable(), hashtable);
        jtemp2 = remoteHighScores.getSoftwareInformation();
        hashtable.put(gameInfoData.SOFTWARE_INFORMATION, jtemp2.toString());
        jtemp3 = remoteHighScores.getAscending();
        hashtable.put(remoteHighScores.ASCENDING, jtemp3.toString());
        displayInfoSingleton = DisplayInfoSingleton_getInstance();
        jtemp4 = BooleanFactory_getInstance();
        hashtable.put(displayInfoSingleton.ORIENTATION, jtemp4.toStringb(displayInfoSingleton.isPortrait()));
        jtemp5 = RemoteHighScoresData_getInstance();
        jtemp6 = GameConfigurationCentral_getInstance();
        hashtable.put(jtemp5.GAME_CONFIGURATION, jtemp6.toString());
        if ((XmlRpcAbeClient_jclinit(), XmlRpcAbeClient_isOnline)) {
            ABHashtable resultHashtable;
            jtemp7 = (XmlRpcRemoteHighScoresClient { }).jinit_XmlRpcRemoteHighScoresClient_3(abeClientInformation, JR_lit("highscoresservicessl.php"), JR_lit("HighScoresService.process"));
            resultHashtable = ((ABHashtable)(jtemp7.get__2(hashtable, this.noCrypt)));
            remoteHighScores.update(resultHashtable);
        }
   }
};


void RemoteHighScoresProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


