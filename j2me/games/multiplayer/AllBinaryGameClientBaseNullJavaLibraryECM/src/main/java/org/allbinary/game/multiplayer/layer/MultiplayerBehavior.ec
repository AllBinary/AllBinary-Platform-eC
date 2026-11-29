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
// package org.allbinary.game.multiplayer.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"

public class MultiplayerBehavior : JObject
{
public:
   MultiplayerBehavior jinit_MultiplayerBehavior_1(JString username)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void startTick()
   {
   }
   virtual void endTick()
   {
   }
   virtual int64 getApproximateElapsed()
   {
        return 0LL;
   }
};

MultiplayerBehavior MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIOR;

void MultiplayerBehavior_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIOR = (MultiplayerBehavior { }).jinit_MultiplayerBehavior_1(jtemp1.EMPTY_STRING);
}


