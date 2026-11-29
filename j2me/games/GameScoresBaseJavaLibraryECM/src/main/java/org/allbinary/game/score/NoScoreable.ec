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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Scoreable"

public class NoScoreable : Scoreable
{
public:
   NoScoreable jinit_NoScoreable_0()
   {
      {
        jinit_Scoreable_1(0);
      }
      return this;
   }
   virtual void addPoints(int points)
   {
   }
   virtual void removePoints(int points)
   {
   }
};

NoScoreable NoScoreable_SINGLETON;

void NoScoreable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoScoreable_SINGLETON = (NoScoreable { }).jinit_NoScoreable_0();
}

NoScoreable NoScoreable_getInstance()
{
        return (NoScoreable_jclinit(), NoScoreable_SINGLETON);
}


