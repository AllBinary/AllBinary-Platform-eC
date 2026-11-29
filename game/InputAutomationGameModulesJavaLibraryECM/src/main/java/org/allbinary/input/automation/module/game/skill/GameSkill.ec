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
// package org.allbinary.input.automation.module.game.skill
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "HashMap"
import "GameSkillType"
import "BasicArrayList"
import "BasicArrayListD"
import "StringMaker"
import "CommonSeps"
import "GameSkillPropertyInterface"

public class GameSkill : JObject
{
public:
   GameSkillType gameSkillType;
   JString extra;
   int time;
   BasicArrayList vector;
   JString GAME_SKILL_LABEL;
   JString EXTRA_LABEL;
   JString TIME_LABEL;

   void jfields_GameSkill()
   {
    this.GAME_SKILL_LABEL = JR_lit("GameSkill: ");
    this.EXTRA_LABEL = JR_lit("Extra: ");
    this.TIME_LABEL = JR_lit("Time: ");
   }
   GameSkill jinit_GameSkill_3(GameSkillType gameSkillType, JString extra, int time)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      GameSkillType jtemp6;
      CommonSeps jtemp7;
      jinit_JObject_0();
      jfields_GameSkill();
      {
        this.setGameSkillType(gameSkillType);
        this.setExtra(extra);
        this.setTime(time);
        this.vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp6 = this.getGameSkillType();
        jtemp7 = CommonSeps_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(jtemp6.getName());
        jtemp3 = jtemp4.append(jtemp7.SPACE);
        jtemp2 = jtemp3.append(extra);
        (GameSkill_jclinit(), GameSkill_hashMap).put(jtemp2.toString(), this);
      }
      return this;
   }
   virtual GameSkillType getGameSkillType()
   {
        return this.gameSkillType;
   }
   virtual void setGameSkillType(GameSkillType gameSkillType)
   {
        this.gameSkillType = gameSkillType;
   }
   virtual JString getExtra()
   {
        return this.extra;
   }
   virtual void setExtra(JString extra)
   {
        this.extra = extra;
   }
   virtual int getTime()
   {
        return this.time;
   }
   virtual void setTime(int time)
   {
        this.time = time;
   }
   virtual void addProperty(JObject gameSkillPropertyInterface)
   {
        this.vector.add(gameSkillPropertyInterface);
   }
   virtual BasicArrayList getProperties()
   {
        return this.vector;
   }
   virtual JString toString()
   {
      GameSkillType jtemp13;
        CommonSeps commonSeps;
        StringMaker stringBuffer;
        commonSeps = CommonSeps_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.GAME_SKILL_LABEL);
        jtemp13 = this.getGameSkillType();
        stringBuffer.append(jtemp13.toString());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(this.EXTRA_LABEL);
        stringBuffer.append(this.getExtra());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(this.TIME_LABEL);
        stringBuffer.appendlong(((int64) this.getTime()));
        return stringBuffer.toString();
   }
};

HashMap GameSkill_hashMap;

void GameSkill_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   GameSkill_hashMap = jtemp1.createHashMap();
}

GameSkill GameSkill_getInstance2(GameSkillType gameSkillType, JString extra)
{
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      CommonSeps jtemp12;
        jtemp12 = CommonSeps_getInstance();
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(gameSkillType.getName());
        jtemp9 = jtemp10.append(jtemp12.SPACE);
        jtemp8 = jtemp9.append(extra);
        return ((GameSkill)((GameSkill_jclinit(), GameSkill_hashMap).get_(jtemp8.toString())));
}


