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

public class GameSkillType : JObject
{
public:
   JString SPELL_GAME_SKILL_TYPE;
   JString name;

   void jfields_GameSkillType()
   {
    this.SPELL_GAME_SKILL_TYPE = JR_lit("SpellGameSkillType: ");
   }
   GameSkillType jinit_GameSkillType_1(JString name)
   {
      jinit_JObject_0();
      jfields_GameSkillType();
      {
        this.setName(name);
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual JString toString()
   {
        return JR_concat(JR_ofString(this.SPELL_GAME_SKILL_TYPE), JR_ofString(this.getName()));
   }
};

GameSkillType GameSkillType_MANA;
GameSkillType GameSkillType_REPLENISH;
GameSkillType GameSkillType_TIMED;
GameSkillType GameSkillType_ATTACK;
GameSkillType GameSkillType_TRANSPORT;

void GameSkillType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameSkillType_MANA = (GameSkillType { }).jinit_GameSkillType_1(JR_lit("Mana"));
   
   GameSkillType_REPLENISH = (GameSkillType { }).jinit_GameSkillType_1(JR_lit("Replenish"));
   
   GameSkillType_TIMED = (GameSkillType { }).jinit_GameSkillType_1(JR_lit("Timed"));
   
   GameSkillType_ATTACK = (GameSkillType { }).jinit_GameSkillType_1(JR_lit("Attack"));
   
   GameSkillType_TRANSPORT = (GameSkillType { }).jinit_GameSkillType_1(JR_lit("Transport"));
}


