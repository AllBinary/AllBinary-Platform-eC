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
import "ScoreableInterface"
import "SmallIntegerSingletonFactory"

public class Scoreable : JObject
{
public:
   int points;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ScoreableInterface") || JObject::jimplements(jname);
   }
   Scoreable jinit_Scoreable_1(int points)
   {
      jinit_JObject_0();
      {
        this.points = points;
      }
      return this;
   }
   virtual void addPoints(int points)
   {
        this.points += points;
   }
   virtual void removePoints(int points)
   {
        this.points -= points;
   }
   virtual void setPoints(int points)
   {
        this.points = points;
   }
   virtual int getPoints()
   {
        return this.points;
   }
};

Integer Scoreable_ID;

void Scoreable_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   Scoreable_ID = jtemp1.getAt(3);
}


