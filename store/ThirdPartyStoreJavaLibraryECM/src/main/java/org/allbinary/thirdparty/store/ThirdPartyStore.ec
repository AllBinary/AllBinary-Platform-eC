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
import "AbeClientInformationInterface"

public class ThirdPartyStore : JObject
{
public:
   bool authorized;
   JString name;
   ThirdPartyStore jinit_ThirdPartyStore_1(JString name)
   {
      jinit_JObject_0();
      {
        this.name = name;
      }
      return this;
   }
   virtual void authorize(JObject clientInformationInterface)
   {
   }
   virtual bool isAuthorized()
   {
        return this.authorized;
   }
   virtual void setAuthorized(bool authorized)
   {
        this.authorized = authorized;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void ThirdPartyStore_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


