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
// package org.allbinary.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameTypeFactory"
import "GameMode"
import "PlayerTypesFactory"
import "LogUtil"
import "GameInfoData"
import "GameType"
import "PlayerType"
import "StringMaker"
import "CommonLabels"
import "CommonSeps"
import "StdUtil"
import "ABHashtable"
import "StringUtil"

public class GameInfo : JObject
{
public:
   LogUtil logUtil;
   GameInfoData gameInfoData;
   GameType gameType;
   GameMode gameMode;
   PlayerType playerType;
   int highestLevel;
   int currentLevel;
   JString NEW_LEVEL;
   JString SET_CURRENT_LEVEL;
   JString NEXT_GAME_LEVEL;

   void jfields_GameInfo()
   {
    this.logUtil = LogUtil_getInstance();
    this.gameInfoData = GameInfoData_getInstance();
    this.NEW_LEVEL = JR_lit("New Level: ");
    this.SET_CURRENT_LEVEL = JR_lit("setCurrentLevel");
    this.NEXT_GAME_LEVEL = JR_lit("nextGameLevel");
   }
   GameInfo jinit_GameInfo_5(GameType gameType, GameMode gameMode, PlayerType playerType, int highestLevel, int currentLevel)
   {
      jinit_JObject_0();
      jfields_GameInfo();
      {
        this.gameType = gameType;
        this.gameMode = gameMode;
        this.setHighestLevel(highestLevel);
        this.currentLevel = currentLevel;
        this.playerType = playerType;
      }
      return this;
   }
   virtual GameType getGameType()
   {
        return this.gameType;
   }
   virtual GameMode getGameMode()
   {
        return this.gameMode;
   }
   virtual PlayerType getPlayerType()
   {
        return this.playerType;
   }
   virtual int getHighestLevel()
   {
        return this.highestLevel;
   }
   virtual void setHighestLevel(int highestLevel)
   {
        this.highestLevel = highestLevel;
   }
   virtual int getCurrentLevel()
   {
        return this.currentLevel;
   }
   virtual void setCurrentLevel(int currentLevel)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        this.currentLevel = currentLevel;
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(this.NEW_LEVEL);
        jtemp3 = jtemp4.appendint(this.getCurrentLevel());
        this.logUtil.putF(jtemp3.toString(), this, this.SET_CURRENT_LEVEL);
   }
   virtual void nextGameLevel()
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      CommonLabels jtemp11;
      CommonSeps jtemp12;
        if (this.getCurrentLevel() < this.getHighestLevel()) {
            this.currentLevel++;
        }
        jtemp11 = CommonLabels_getInstance();
        jtemp12 = CommonSeps_getInstance();
        jtemp10 = (StringMaker { }).jinit_StringMaker_0();
        jtemp9 = jtemp10.append(jtemp11.NEXT);
        jtemp8 = jtemp9.append(jtemp12.SPACE);
        jtemp7 = jtemp8.append(this.NEW_LEVEL);
        jtemp6 = jtemp7.appendint(this.getCurrentLevel());
        this.logUtil.putF(jtemp6.toString(), this, this.NEXT_GAME_LEVEL);
   }
   virtual void previousGameLevel()
   {
        if (this.getCurrentLevel() > 1) {
            this.currentLevel--;
        }
   }
   virtual bool isLastLevel()
   {
        if (this.getCurrentLevel() >= this.getHighestLevel()) {
            return true;
        } else {
            return false;
        }
   }
   virtual ABHashtable toHashtable()
   {
      StdUtil jtemp13;
      GameType jtemp14;
        ABHashtable hashtable;
        jtemp13 = StdUtil_getInstance();
        hashtable = jtemp13.createHashtable();
        jtemp14 = this.getGameType();
        hashtable.put_2_ObjectObject(this.gameInfoData.GAME_TYPE, jtemp14.toString());
        hashtable.put_2_ObjectObject(this.gameInfoData.GAME_MODE, this.gameMode.toString());
        hashtable.put_2_ObjectObject(this.gameInfoData.PLAYER_TYPE, this.playerType.toString());
        hashtable.put_2_ObjectObject(this.gameInfoData.HIGHEST_LEVEL, JR_ofInt(this.getHighestLevel()));
        hashtable.put_2_ObjectObject(this.gameInfoData.CURRENT_LEVEL, JR_ofInt(this.currentLevel));
        return hashtable;
   }
   virtual JString toString()
   {
      GameType jtemp15;
      StringUtil jtemp16;
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        stringBuffer.append(this.gameInfoData.GAME_TYPE);
        stringBuffer.append(commonSeps.EQUALS);
        jtemp15 = this.getGameType();
        stringBuffer.append(jtemp15.toString());
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.GAME_MODE);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.append(this.gameMode.toString());
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.PLAYER_TYPE);
        stringBuffer.append(commonSeps.EQUALS);
        jtemp16 = StringUtil_getInstance();
        stringBuffer.append(jtemp16.toString1(this.playerType));
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.HIGHEST_LEVEL);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.appendint(this.getHighestLevel());
        stringBuffer.append(commonSeps.COMMA_SEP);
        stringBuffer.append(this.gameInfoData.CURRENT_LEVEL);
        stringBuffer.append(commonSeps.EQUALS);
        stringBuffer.appendint(this.currentLevel);
        return stringBuffer.toString();
   }
};

GameInfo GameInfo_NONE;
JString GameInfo_LEVEL_NAME;

void GameInfo_jclinit()
{
   static bool jdone = false;
      GameTypeFactory jtemp1;
      PlayerTypesFactory jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = GameTypeFactory_getInstance();
    jtemp2 = PlayerTypesFactory_getInstance();
    
   GameInfo_NONE = (GameInfo { }).jinit_GameInfo_5(jtemp1.NONE, (GameMode_jclinit(), GameMode_NONE), jtemp2.PLAYER_TYPE_ONE, -1, -1);
   
   GameInfo_LEVEL_NAME = JR_lit("LEVEL");
}


