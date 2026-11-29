/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HealthListenerInterface"

public class NullHealthListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HealthListenerInterface") || JObject::jimplements(jname);
   }

   NullHealthListener jinit_NullHealthListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onHealthChange()
   {
   }
};

NullHealthListener NullHealthListener_NULL_HEALTH_LISTENER;

void NullHealthListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullHealthListener_NULL_HEALTH_LISTENER = (NullHealthListener { }).jinit_NullHealthListener_0();
}


