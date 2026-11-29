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
// package org.allbinary.thirdparty.store
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ThirdPartyStore"
import "StringUtil"
import "AbeClientInformationInterface"

public class NoThirdPartyStore : ThirdPartyStore
{
public:
   NoThirdPartyStore jinit_NoThirdPartyStore_0()
   {
      StringUtil jtemp1;
      {
        jtemp1 = StringUtil_getInstance();
        jinit_ThirdPartyStore_1(jtemp1.EMPTY_STRING);
      }
      return this;
   }
   virtual void authorize(JObject clientInformationInterface)
   {
        this.setAuthorized(true);
   }
};


void NoThirdPartyStore_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


