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
// package org.allbinary.logic.java.characters
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CharacterSetData : JObject
{
public:
   JString US_ASCII;
   JString ISO_8859_1;
   JString UTF_8;
   JString UTF_16;
   JString UTF_16BE;
   JString UTF_16LE;

   void jfields_CharacterSetData()
   {
    this.US_ASCII = JR_lit("US-ASCII");
    this.ISO_8859_1 = JR_lit("ISO-8859-1");
    this.UTF_8 = JR_lit("UTF-8");
    this.UTF_16 = JR_lit("UTF-16");
    this.UTF_16BE = JR_lit("UTF-16BE");
    this.UTF_16LE = JR_lit("UTF-16LE");
   }
   CharacterSetData jinit_CharacterSetData_0()
   {
      jinit_JObject_0();
      jfields_CharacterSetData();
      {
      }
      return this;
   }
};

CharacterSetData CharacterSetData_instance;

void CharacterSetData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CharacterSetData_instance = (CharacterSetData { }).jinit_CharacterSetData_0();
}

CharacterSetData CharacterSetData_getInstance()
{
        return (CharacterSetData_jclinit(), CharacterSetData_instance);
}


