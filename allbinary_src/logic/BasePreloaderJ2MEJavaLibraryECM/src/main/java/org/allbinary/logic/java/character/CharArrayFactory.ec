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
// package org.allbinary.logic.java.character
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CharArrayFactory : JObject
{
public:
   uint16 * zeroCharArray;

   void jfields_CharArrayFactory()
   {
    this.zeroCharArray = ((uint16 *) JR_newArray(sizeof(uint16), 0));
   }

   CharArrayFactory jinit_CharArrayFactory_0()
   {
      jinit_JObject_0();
      jfields_CharArrayFactory();
      return this;
   }
   virtual uint16 * getZeroCharArray()
   {
        return this.zeroCharArray;
   }
};

CharArrayFactory CharArrayFactory_instance;

void CharArrayFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CharArrayFactory_instance = (CharArrayFactory { }).jinit_CharArrayFactory_0();
}

CharArrayFactory CharArrayFactory_getInstance()
{
        return (CharArrayFactory_jclinit(), CharArrayFactory_instance);
}


