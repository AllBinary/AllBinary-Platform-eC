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
import "IntermissionEnableListenerInterface"

public class NullIntermissionEnableListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "IntermissionEnableListenerInterface") || JObject::jimplements(jname);
   }
   NullIntermissionEnableListener jinit_NullIntermissionEnableListener_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void notifyIntermission(bool enable)
   {
   }
};

JObject NullIntermissionEnableListener_SINGLETON;

void NullIntermissionEnableListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullIntermissionEnableListener_SINGLETON = (NullIntermissionEnableListener { }).jinit_NullIntermissionEnableListener_0();
}

JObject NullIntermissionEnableListener_getInstance()
{
        return (NullIntermissionEnableListener_jclinit(), NullIntermissionEnableListener_SINGLETON);
}


