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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LockedUtilInterface"
import "LockableFeature"

public class LockedUtil : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LockedUtilInterface") || JObject::jimplements(jname);
   }

   LockedUtil jinit_LockedUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool isLocked()
   {
        return false;
   }
   virtual bool isLockedFeature(LockableFeature lockableFeatrue)
   {
        return false;
   }
};

LockedUtil LockedUtil_instance;

void LockedUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LockedUtil_instance = (LockedUtil { }).jinit_LockedUtil_0();
}

LockedUtil LockedUtil_getInstance()
{
        return (LockedUtil_jclinit(), LockedUtil_instance);
}


