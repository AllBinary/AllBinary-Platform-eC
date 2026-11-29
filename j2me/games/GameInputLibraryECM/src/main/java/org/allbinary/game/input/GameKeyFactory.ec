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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "GameKey"
import "InputFactory"
import "Canvas"
import "CommonPhoneStrings"

public class GameKeyFactory : JObject
{
public:
   GameKey NONE;
   GameKey UP;
   GameKey DOWN;
   GameKey LEFT;
   GameKey RIGHT;
   GameKey KEY_POUND;
   GameKey KEY_STAR;
   GameKey KEY_NUM0;
   GameKey KEY_NUM1;
   GameKey KEY_NUM2;
   GameKey KEY_NUM3;
   GameKey KEY_NUM4;
   GameKey KEY_NUM5;
   GameKey KEY_NUM6;
   GameKey KEY_NUM7;
   GameKey KEY_NUM8;
   GameKey KEY_NUM9;
   GameKey GAME_A;
   GameKey GAME_B;
   GameKey GAME_C;
   GameKey GAME_D;
   GameKey FIRE;
   GameKey LEVEL_DOWN;
   GameKey LEVEL_UP;

   void jfields_GameKeyFactory()
   {
      InputFactory jtemp3;
      CommonPhoneStrings jtemp4;
      CommonPhoneStrings jtemp5;
      CommonPhoneStrings jtemp6;
      CommonPhoneStrings jtemp7;
      CommonPhoneStrings jtemp8;
      CommonPhoneStrings jtemp9;
      CommonPhoneStrings jtemp10;
      CommonPhoneStrings jtemp11;
      CommonPhoneStrings jtemp12;
      CommonPhoneStrings jtemp13;
      CommonPhoneStrings jtemp14;
      CommonPhoneStrings jtemp15;
      CommonPhoneStrings jtemp16;
      CommonPhoneStrings jtemp17;
      CommonPhoneStrings jtemp18;
    jtemp3 = InputFactory_getInstance();
    this.NONE = (GameKey { }).jinit_GameKey_2(jtemp3.MAX - 1, JR_lit("None"));
    jtemp4 = CommonPhoneStrings_getInstance();
    this.UP = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_UP), jtemp4.UP);
    jtemp5 = CommonPhoneStrings_getInstance();
    this.DOWN = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_DOWN), jtemp5.DOWN);
    jtemp6 = CommonPhoneStrings_getInstance();
    this.LEFT = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_LEFT), jtemp6.LEFT);
    jtemp7 = CommonPhoneStrings_getInstance();
    this.RIGHT = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_RIGHT), jtemp7.RIGHT);
    this.KEY_POUND = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_POUND), JR_lit("POUND"));
    this.KEY_STAR = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_STAR), JR_lit("STAR"));
    jtemp8 = CommonPhoneStrings_getInstance();
    this.KEY_NUM0 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM0), jtemp8.ZERO);
    jtemp9 = CommonPhoneStrings_getInstance();
    this.KEY_NUM1 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM1), jtemp9.ONE);
    jtemp10 = CommonPhoneStrings_getInstance();
    this.KEY_NUM2 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM2), jtemp10.TWO);
    jtemp11 = CommonPhoneStrings_getInstance();
    this.KEY_NUM3 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM3), jtemp11.THREE);
    jtemp12 = CommonPhoneStrings_getInstance();
    this.KEY_NUM4 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM4), jtemp12.FOUR);
    jtemp13 = CommonPhoneStrings_getInstance();
    this.KEY_NUM5 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM5), jtemp13.FIVE);
    jtemp14 = CommonPhoneStrings_getInstance();
    this.KEY_NUM6 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM6), jtemp14.SIX);
    jtemp15 = CommonPhoneStrings_getInstance();
    this.KEY_NUM7 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM7), jtemp15.SEVEN);
    jtemp16 = CommonPhoneStrings_getInstance();
    this.KEY_NUM8 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM8), jtemp16.EIGHT);
    jtemp17 = CommonPhoneStrings_getInstance();
    this.KEY_NUM9 = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM9), jtemp17.NINE);
    this.GAME_A = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_GAME_A), JR_lit("Game A"));
    this.GAME_B = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_GAME_B), JR_lit("Game B"));
    this.GAME_C = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_GAME_C), JR_lit("Game C"));
    this.GAME_D = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_GAME_D), JR_lit("Game D"));
    jtemp18 = CommonPhoneStrings_getInstance();
    this.FIRE = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_FIRE), jtemp18.FIRE);
    this.LEVEL_DOWN = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM9) + 1, JR_lit("Cheat Level Up"));
    this.LEVEL_UP = (GameKey { }).jinit_GameKey_2((Canvas_jclinit(), Canvas_KEY_NUM9) + 2, JR_lit("Cheat Level Down"));
   }

   GameKeyFactory jinit_GameKeyFactory_0()
   {
      jinit_JObject_0();
      jfields_GameKeyFactory();
      return this;
   }
};

JObject GameKeyFactory_instance;

void GameKeyFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameKeyFactory_instance = jtemp1.NULL_OBJECT;
}

GameKeyFactory GameKeyFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameKeyFactory_jclinit(), GameKeyFactory_instance) == jtemp2.NULL_OBJECT) {
            GameKeyFactory_instance = (GameKeyFactory { }).jinit_GameKeyFactory_0();
        }
        return ((GameKeyFactory)((GameKeyFactory_jclinit(), GameKeyFactory_instance)));
}


