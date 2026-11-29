/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.capital
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class Capital : JObject
{
public:
   int value;
   Capital jinit_Capital_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual int getTotalMoney()
   {
        return this.value;
   }
   virtual void removeMoney(int points)
   {
        this.value -= points;
   }
   virtual void addMoney(int points)
   {
        this.value += points;
   }
};


void Capital_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


