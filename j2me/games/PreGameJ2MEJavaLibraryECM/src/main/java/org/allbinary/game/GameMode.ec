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
import "StringUtil"

public class GameMode : JObject
{
public:
   JString name;

   void jfields_GameMode()
   {
      StringUtil jtemp2;
    jtemp2 = StringUtil_getInstance();
    this.name = jtemp2.EMPTY_STRING;
   }
   GameMode jinit_GameMode_1(JString name)
   {
      jinit_JObject_0();
      jfields_GameMode();
      {
        this.setName(name);
      }
      return this;
   }
   void setName(JString name)
   {
        this.name = name;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString toString()
   {
        return this.getName();
   }
};

GameMode GameMode_NONE;
GameMode GameMode_SERVER;
GameMode GameMode_CLIENT;

void GameMode_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   GameMode_NONE = (GameMode { }).jinit_GameMode_1(jtemp1.NULL_STRING);
   
   GameMode_SERVER = (GameMode { }).jinit_GameMode_1(JR_lit("Server"));
   
   GameMode_CLIENT = (GameMode { }).jinit_GameMode_1(JR_lit("Client"));
}


