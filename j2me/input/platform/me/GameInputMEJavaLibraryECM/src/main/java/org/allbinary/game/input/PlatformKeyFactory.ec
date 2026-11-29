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
import "NullUtil"
import "J2MEGameKey"
import "J2MEKeyFactory"
import "Input"

public class PlatformKeyFactory : JObject
{
public:

   PlatformKeyFactory jinit_PlatformKeyFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString getString(int keyCode)
   {
        return J2MEGameKey_getString(keyCode);
   }
   virtual bool isSubmission(Input input)
   {
      J2MEKeyFactory jtemp3;
        jtemp3 = J2MEKeyFactory_getInstance();
        return jtemp3.isSubmission(input);
   }
   virtual bool isDelete(Input input)
   {
      J2MEKeyFactory jtemp4;
        jtemp4 = J2MEKeyFactory_getInstance();
        return jtemp4.isDelete(input);
   }
   virtual bool isBackSpace(Input input)
   {
      J2MEKeyFactory jtemp5;
        jtemp5 = J2MEKeyFactory_getInstance();
        return jtemp5.isBackSpace(input);
   }
   virtual bool isLeft(Input input)
   {
      J2MEKeyFactory jtemp6;
        jtemp6 = J2MEKeyFactory_getInstance();
        return jtemp6.isLeft(input);
   }
   virtual bool isRight(Input input)
   {
      J2MEKeyFactory jtemp7;
        jtemp7 = J2MEKeyFactory_getInstance();
        return jtemp7.isRight(input);
   }
   virtual bool isUp(Input input)
   {
      J2MEKeyFactory jtemp8;
        jtemp8 = J2MEKeyFactory_getInstance();
        return jtemp8.isUp(input);
   }
   virtual bool isDown(Input input)
   {
      J2MEKeyFactory jtemp9;
        jtemp9 = J2MEKeyFactory_getInstance();
        return jtemp9.isDown(input);
   }
   virtual bool isEnter(Input input)
   {
      J2MEKeyFactory jtemp10;
        jtemp10 = J2MEKeyFactory_getInstance();
        return jtemp10.isEnter(input);
   }
};

JObject PlatformKeyFactory_instance;

void PlatformKeyFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   PlatformKeyFactory_instance = jtemp1.NULL_OBJECT;
}

PlatformKeyFactory PlatformKeyFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((PlatformKeyFactory_jclinit(), PlatformKeyFactory_instance) == jtemp2.NULL_OBJECT) {
            PlatformKeyFactory_instance = (PlatformKeyFactory { }).jinit_PlatformKeyFactory_0();
        }
        return ((PlatformKeyFactory)((PlatformKeyFactory_jclinit(), PlatformKeyFactory_instance)));
}


