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
import "AbeClientInformation"
import "LongArrayIdentifierInterface"

public class StoreAppClientInformation : AbeClientInformation
{
public:
   int64 * longArrayIdentifier;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LongArrayIdentifierInterface") || AbeClientInformation::jimplements(jname);
   }
   StoreAppClientInformation jinit_StoreAppClientInformation_5(JString name, JString version, JString specialName, JString shortName, int64 * longArrayIdentifier)
   {
      {
        jinit_AbeClientInformation_4(name, version, specialName, shortName);
        this.longArrayIdentifier = longArrayIdentifier;
      }
      return this;
   }
   virtual int64 * getLongArrayIdentifier()
   {
        return this.longArrayIdentifier;
   }
};


void StoreAppClientInformation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


