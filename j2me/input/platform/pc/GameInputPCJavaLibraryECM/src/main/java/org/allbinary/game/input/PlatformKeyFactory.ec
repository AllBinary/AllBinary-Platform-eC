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
import "PCGameKey"
import "PCKeyFactory"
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
        return PCGameKey_getString(keyCode);
   }
   virtual bool isSubmission(Input input)
   {
      PCKeyFactory jtemp3;
        jtemp3 = PCKeyFactory_getInstance();
        return jtemp3.isSubmission(input);
   }
   virtual bool isDelete(Input input)
   {
      PCKeyFactory jtemp4;
        jtemp4 = PCKeyFactory_getInstance();
        return jtemp4.isDelete(input);
   }
   virtual bool isBackSpace(Input input)
   {
      PCKeyFactory jtemp5;
        jtemp5 = PCKeyFactory_getInstance();
        return jtemp5.isBackSpace(input);
   }
   virtual bool isUp(Input input)
   {
      PCKeyFactory jtemp6;
        jtemp6 = PCKeyFactory_getInstance();
        return jtemp6.isUp(input);
   }
   virtual bool isDown(Input input)
   {
      PCKeyFactory jtemp7;
        jtemp7 = PCKeyFactory_getInstance();
        return jtemp7.isDown(input);
   }
   virtual bool isEnter(Input input)
   {
      PCKeyFactory jtemp8;
        jtemp8 = PCKeyFactory_getInstance();
        return jtemp8.isEnter(input);
   }
   virtual bool isLeft(Input input)
   {
      PCKeyFactory jtemp9;
        jtemp9 = PCKeyFactory_getInstance();
        return jtemp9.isLeft(input);
   }
   virtual bool isRight(Input input)
   {
      PCKeyFactory jtemp10;
        jtemp10 = PCKeyFactory_getInstance();
        return jtemp10.isRight(input);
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


