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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicPlayer"
import "StringUtil"
import "NullControl"
import "Control"

public class NoPlayer : BasicPlayer
{
public:
   NoPlayer jinit_NoPlayer_0()
   {
      jinit_BasicPlayer_0();
      {
      }
      return this;
   }
   virtual void close_0()
   {
   }
   virtual JString getContentType_0()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.NULL_STRING;
   }
   virtual JObject getControl_1_String(JString controlType)
   {
        return (NullControl { }).jinit_NullControl_0();
   }
   virtual JObject * getControls_0()
   {
        return ((JObject *) JR_newArray(sizeof(JObject), 0));
   }
};

NoPlayer NoPlayer_NO_PLAYER;

void NoPlayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoPlayer_NO_PLAYER = (NoPlayer { }).jinit_NoPlayer_0();
}


