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
import "NoThirdPartyStore"
import "ThirdPartyStore"

public class ThirdPartyStoreFactory : JObject
{
public:
   ThirdPartyStoreFactory jinit_ThirdPartyStoreFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

NoThirdPartyStore ThirdPartyStoreFactory_instance;

void ThirdPartyStoreFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThirdPartyStoreFactory_instance = (NoThirdPartyStore { }).jinit_NoThirdPartyStore_0();
}

ThirdPartyStore ThirdPartyStoreFactory_getInstance()
{
        return (ThirdPartyStoreFactory_jclinit(), ThirdPartyStoreFactory_instance);
}


