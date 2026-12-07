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
import "HighScores"
import "LogUtil"
import "EnumerationUtil"
import "StdUtil"
import "ABHashtable"
import "AbeClientInformationInterface"
import "SoftwareInformation"
import "RemoteHighScoresProcessorFactory"
import "GameInfo"
import "CommonStrings"
import "RemoteErrorHighScoresSingletonFactory"
import "RemoteHighScoresSubmissionProcessorFactory"
import "HighScore"
import "RemoteHighScoresData"
import "BasicArrayList"
import "StringMaker"
import "CommonLabels"
import "Enumeration"

public class RemoteHighScores : HighScores
{
public:
   LogUtil logUtil;
   EnumerationUtil enumerationUtil;
   JObject abeClientInformation;
   SoftwareInformation softwareInformation;
   Boolean ascending;
   JString ASCENDING;

   void jfields_RemoteHighScores()
   {
    this.logUtil = LogUtil_getInstance();
    this.enumerationUtil = EnumerationUtil_getInstance();
    this.ASCENDING = JR_lit("ASCENDING");
   }
   RemoteHighScores jinit_RemoteHighScores_7(JObject abeClientInformation, SoftwareInformation softwareInformation, GameInfo gameInfo, JString heading, JString columnTwoHeading, Boolean ascending, bool preload)
   {
      JObject jtemp2;
      {
        jinit_HighScores_3(gameInfo.toString(), heading, columnTwoHeading);
        jfields_RemoteHighScores();
        this.abeClientInformation = abeClientInformation;
        this.softwareInformation = softwareInformation;
        this.setAscending(ascending);
        if (preload) {
            jtemp2 = RemoteHighScoresProcessorFactory_getInstance();
            ((void (*)(void *, void *, void *, void *))JR_method(jtemp2, "process"))(jtemp2, this, this.abeClientInformation, gameInfo);
        }
      }
      return this;
   }
   virtual void addHighScore(HighScore newHighScore)
   {
      JObject jtemp3;
        jtemp3 = RemoteHighScoresSubmissionProcessorFactory_getInstance();
        ((void (*)(void *, void *, void *, void *))JR_method(jtemp3, "process"))(jtemp3, this, this.abeClientInformation, newHighScore);
   }
   virtual void update(ABHashtable hashtable)
   {
      BasicArrayList jtemp4;
      RemoteHighScoresData jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      CommonLabels jtemp9;
      BasicArrayList jtemp10;
        BasicArrayList vector;
        jtemp4 = this.getList();
        jtemp4.clear();
        jtemp5 = RemoteHighScoresData_getInstance();
        vector = ((BasicArrayList)(hashtable.get_(((JObject)(jtemp5.HIGH_SCORES)))));
        if (vector != null) {
            int size;
            size = vector.size();
            { int index; for (index = 0; index < size; index++) {
                BasicArrayList highScoreVector;
                JString displayName;
                JString score;
                int64 longScore;
                HighScore highScore;
                highScoreVector = ((BasicArrayList)(vector.get_(index)));
                displayName = ((JString)(highScoreVector.get_(0)));
                score = ((JString)(highScoreVector.get_(1)));
                longScore = Long_parseLong(score);
                highScore = (HighScore { }).jinit_HighScore_4(-1, displayName, null, longScore);
                jtemp10 = this.getList();
                jtemp10.add(highScore);
            } }
        } else {
            JString NEXT_ELEMENT;
            CommonStrings commonStrings;
            JObject enumeration;
            JObject nextElement;
            jtemp9 = CommonLabels_getInstance();
            jtemp8 = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = jtemp8.append(jtemp9.NEXT);
            jtemp6 = jtemp7.append(JR_lit("Element: "));
            NEXT_ELEMENT = jtemp6.toString();
            commonStrings = CommonStrings_getInstance();
            enumeration = hashtable.elements();
            nextElement = null;
            while (this.enumerationUtil.hasMoreElements(enumeration)) {
                nextElement = this.enumerationUtil.nextElement(enumeration);
                this.logUtil.putF(JR_concat(JR_ofString(NEXT_ELEMENT), JR_ofObject(nextElement)), this, commonStrings.PROCESS);
            }
        }
   }
   void setAscending(Boolean ascending)
   {
        this.ascending = ascending;
   }
   virtual Boolean getAscending()
   {
        return this.ascending;
   }
   virtual SoftwareInformation getSoftwareInformation()
   {
        return this.softwareInformation;
   }
};

ABHashtable RemoteHighScores_hashTable;

void RemoteHighScores_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   RemoteHighScores_hashTable = jtemp1.createHashtable();
}

// synchronized
HighScores RemoteHighScores_getInstance6(JObject abeClientInformation, SoftwareInformation softwareInformation, GameInfo gameInfo, JString heading, JString columnTwoHeading, Boolean isAscending)
{
        return RemoteHighScores_getInstancePreload(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, true);
}

// synchronized
HighScores RemoteHighScores_getInstancePreload(JObject abeClientInformation, SoftwareInformation softwareInformation, GameInfo gameInfo, JString heading, JString columnTwoHeading, Boolean isAscending, bool preload)
{
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HighScores highScores;
            highScores = ((HighScores)((RemoteHighScores_jclinit(), RemoteHighScores_hashTable).get_(gameInfo)));
            if (highScores == null) {
                highScores = (RemoteHighScores { }).jinit_RemoteHighScores_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload);
                (RemoteHighScores_jclinit(), RemoteHighScores_hashTable).put(gameInfo, highScores);
            }
            { HighScores jreturnValue = highScores; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, RemoteErrorHighScoresSingletonFactory_getInstance(), commonStrings.GET_INSTANCE, e);
            return RemoteErrorHighScoresSingletonFactory_getInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


