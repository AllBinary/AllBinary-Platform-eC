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
import "PlayerGameInput"
import "BasicArrayListD"
import "GameKeyEvent"

public class NoPlayerGameInput : PlayerGameInput
{
public:
   NoPlayerGameInput jinit_NoPlayerGameInput_0()
   {
      {
        jinit_PlayerGameInput_3((BasicArrayListD { }).jinit_BasicArrayListD_0(), (BasicArrayListD { }).jinit_BasicArrayListD_0(), -1);
      }
      return this;
   }
   virtual void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
   }
   virtual void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
   }
};

NoPlayerGameInput NoPlayerGameInput_SINGLETON;

void NoPlayerGameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoPlayerGameInput_SINGLETON = (NoPlayerGameInput { }).jinit_NoPlayerGameInput_0();
}

NoPlayerGameInput NoPlayerGameInput_getInstance()
{
        return (NoPlayerGameInput_jclinit(), NoPlayerGameInput_SINGLETON);
}


