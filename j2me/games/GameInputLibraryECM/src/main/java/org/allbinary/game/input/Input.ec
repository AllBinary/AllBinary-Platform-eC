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
import "StringUtil"
import "StringMaker"

public class Input : JObject
{
public:
   int id;
   JString name;

   void jfields_Input()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
   }
   Input jinit_Input_2(int id, JString name)
   {
      jinit_JObject_0();
      jfields_Input();
      {
        this.setId(id);
        this.setName(name);
      }
      return this;
   }
   virtual int getId()
   {
        return this.id;
   }
   void setId(int key)
   {
        this.id = key;
   }
   virtual JString getName()
   {
        return this.name;
   }
   void setName(JString keyName)
   {
        this.name = keyName;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Name: "));
        stringBuffer.append(this.getName());
        stringBuffer.append(JR_lit(" Id: "));
        stringBuffer.appendint(this.getId());
        return stringBuffer.toString();
   }
};


void Input_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


