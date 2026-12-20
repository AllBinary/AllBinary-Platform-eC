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
// package org.allbinary.game.score.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HighScoresResultsListener"
import "LogUtil"
import "CommonStrings"
import "Command"
import "StringUtil"
import "HighScoresFactoryInterface"
import "HighScores"
import "HighScore"
import "AbeClientInformationInterface"
import "GameInfo"
import "HighScoresHelperBaseInterface"
import "CommandListener"
import "HighScoreNamePersistanceSingleton"
import "StringMaker"
import "MyCanvas"

public class HighScoreUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject highScoresFactoryInterface;
   HighScores * highScoresArray;
   HighScore highScore;
   JObject abeClientInformation;
   GameInfo gameInfo;
   JObject highScoresHelper;
   bool firstTime;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HighScoresResultsListener") || JObject::jimplements(jname);
   }

   void jfields_HighScoreUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.firstTime = true;
   }
   HighScoreUtil jinit_HighScoreUtil_7(JObject highScoresFactoryInterface, JObject highScoresHelper, JObject abeClientInformation, GameInfo gameInfo, JObject cmdListener, JString name, HighScore highScore)
   {
      jinit_JObject_0();
      jfields_HighScoreUtil();
      {
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresHelper = highScoresHelper;
        this.highScoresArray = (void *)(((HighScores *)((void * (*)(void *))JR_method(this.highScoresHelper, "getHighScoresArray"))(this.highScoresHelper)));
        this.highScore = highScore;
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
      }
      return this;
   }
   virtual void setHighScoresArray(HighScores * highScoresArray)
   {
        this.highScoresArray = highScoresArray;
        this.firstTime = 0;
        this.saveHighScore();
   }
   virtual void update(JString name)
   {
      HighScoreNamePersistanceSingleton jtemp2;
        jtemp2 = HighScoreNamePersistanceSingleton_getInstance();
        jtemp2.save(this.abeClientInformation, this.gameInfo, name);
        this.highScore.setName(name);
   }
   virtual void saveHighScore()
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringUtil jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        int size;
        HighScores highScores;
        JString highScoresAsString;
        jtemp6 = StringUtil_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(this.commonStrings.START);
        jtemp3 = jtemp4.append(jtemp6.toString1(this.highScore));
        this.logUtil.putF(jtemp3.toString(), this, JR_lit("saveHighScore"));
        size = JR_len(this.highScoresArray);
        if (this.firstTime && size == 0) {
            this.logUtil.putF(JR_lit("Games canvas did not give us any HighScores"), this, JR_lit("saveHighScore"));
            ((void (*)(void *, void *, void *))JR_method(this.highScoresFactoryInterface, "fetchHighScores"))(this.highScoresFactoryInterface, this.gameInfo, this);
            return;
        }
        highScores = null;
        highScoresAsString = null;
        { int index; for (index = 0; index < size; index++) {
            highScores = this.highScoresArray[JR_index((void *)(this.highScoresArray), index)];
            highScores.addHighScore(this.highScore);
            highScoresAsString = highScores.toString();
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(JR_lit("Added/Adding Score: "));
            jtemp7 = jtemp8.append(highScoresAsString);
            this.logUtil.putF(jtemp7.toString(), this, JR_lit("saveHighScore"));
        } }
        ((void (*)(void *, void *))JR_method(this.highScoresHelper, "setHighScoresArray"))(this.highScoresHelper, (void *)(this.highScoresArray));
   }
   virtual void submit(MyCanvas myCanvas)
   {
        JObject commandListener;
        commandListener = myCanvas.getCustomCommandListener();
        ((void (*)(void *, void *, void *))JR_method(commandListener, "commandAction_2_CommandDisplayable"))(commandListener, (HighScoreUtil_jclinit(), HighScoreUtil_SUBMIT_TEXTBOX_COMMAND), myCanvas);
   }
};

Command HighScoreUtil_SUBMIT_TEXTBOX_COMMAND;

void HighScoreUtil_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   HighScoreUtil_SUBMIT_TEXTBOX_COMMAND = (Command { }).jinit_Command_4(JR_lit("Submit"), jtemp1.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
}


