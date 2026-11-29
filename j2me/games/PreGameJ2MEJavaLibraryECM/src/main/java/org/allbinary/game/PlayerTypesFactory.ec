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
import "PlayerType"

public class PlayerTypesFactory : JObject
{
public:
   PlayerType PLAYER_TYPE_ONE;
   PlayerType PLAYER_TYPE_TWO;
   PlayerType PLAYER_TYPE_THREE;

   void jfields_PlayerTypesFactory()
   {
    this.PLAYER_TYPE_ONE = (PlayerType { }).jinit_PlayerType_2(JR_lit("Player Type One"), 0);
    this.PLAYER_TYPE_TWO = (PlayerType { }).jinit_PlayerType_2(JR_lit("Player Type Two"), 1);
    this.PLAYER_TYPE_THREE = (PlayerType { }).jinit_PlayerType_2(JR_lit("Player Type Three"), 2);
   }

   PlayerTypesFactory jinit_PlayerTypesFactory_0()
   {
      jinit_JObject_0();
      jfields_PlayerTypesFactory();
      return this;
   }
};

PlayerTypesFactory PlayerTypesFactory_SINGLETON;

void PlayerTypesFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlayerTypesFactory_SINGLETON = (PlayerTypesFactory { }).jinit_PlayerTypesFactory_0();
}

PlayerTypesFactory PlayerTypesFactory_getInstance()
{
        return (PlayerTypesFactory_jclinit(), PlayerTypesFactory_SINGLETON);
}


