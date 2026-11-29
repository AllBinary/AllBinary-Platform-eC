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

public class ThirdPartyMessageFactory : JObject
{
public:
   JString AUTHORIZED;
   JString NOT_AUTHORIZED;
   JString LINKAGE_ERROR;

   void jfields_ThirdPartyMessageFactory()
   {
    this.AUTHORIZED = JR_lit("Authorized");
    this.NOT_AUTHORIZED = JR_lit("Not Authorized");
    this.LINKAGE_ERROR = JR_lit("Linkage Error");
   }

   ThirdPartyMessageFactory jinit_ThirdPartyMessageFactory_0()
   {
      jinit_JObject_0();
      jfields_ThirdPartyMessageFactory();
      return this;
   }
};

ThirdPartyMessageFactory ThirdPartyMessageFactory_instance;

void ThirdPartyMessageFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThirdPartyMessageFactory_instance = (ThirdPartyMessageFactory { }).jinit_ThirdPartyMessageFactory_0();
}

ThirdPartyMessageFactory ThirdPartyMessageFactory_getInstance()
{
        return (ThirdPartyMessageFactory_jclinit(), ThirdPartyMessageFactory_instance);
}


