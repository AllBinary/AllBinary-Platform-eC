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

public class PlayerType : JObject
{
public:
   int id;
   JString name;

   void jfields_PlayerType()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
   }
   PlayerType jinit_PlayerType_2(JString name, int value)
   {
      jinit_JObject_0();
      jfields_PlayerType();
      {
        this.name = name;
        this.id = value;
      }
      return this;
   }
   virtual int getId()
   {
        return this.id;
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


void PlayerType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


