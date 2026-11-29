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
import "Input"
import "StringUtil"
import "StringMaker"

public class GameKey : Input
{
public:
   GameKey jinit_GameKey_2(int key, JString name)
   {
      {
        jinit_Input_2(key, name);
      }
      return this;
   }
   virtual JString toString()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = jtemp4.append(JR_lit("GameKey "));
        jtemp2 = jtemp3.append(Input::toString());
        return jtemp2.toString();
   }
};

GameKey GameKey_NULL_GAME_KEY;

void GameKey_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   GameKey_NULL_GAME_KEY = (GameKey { }).jinit_GameKey_2(-1, jtemp1.NULL_STRING);
}


